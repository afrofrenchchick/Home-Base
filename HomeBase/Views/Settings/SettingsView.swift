import SwiftUI
import SwiftData

struct SettingsView: View {
    @Environment(SubscriptionStatus.self) private var subscriptionStatus
    @Query private var profiles: [UserProfile]
    @State private var showPaywall = false
    @State private var notificationsEnabled = false

    private var profile: UserProfile? { profiles.first }

    var body: some View {
        NavigationStack {
            Form {
                subscriptionSection

                if let profile {
                    Section("Home") {
                        NavigationLink("Edit Home Profile") {
                            HomeProfileView(profile: profile)
                        }
                    }
                }

                if subscriptionStatus.currentTier == .family {
                    Section("Household") {
                        NavigationLink("Family Sharing") {
                            FamilyShareView()
                        }
                    }
                }

                notificationSection
            }
            .navigationTitle("Settings")
            .sheet(isPresented: $showPaywall) { PaywallView() }
            .task { await checkNotificationStatus() }
        }
    }

    private var subscriptionSection: some View {
        Section("Subscription") {
            HStack {
                Text("Plan")
                Spacer()
                SubscriptionBadgeView(tier: subscriptionStatus.currentTier)
                if subscriptionStatus.currentTier == .free {
                    Text("Free").foregroundStyle(.secondary)
                }
            }
            if !subscriptionStatus.isActive {
                Button("Upgrade to Premium") { showPaywall = true }
                    .foregroundStyle(.tint)
            }
        }
    }

    private var notificationSection: some View {
        Section("Notifications") {
            Toggle("Daily Reminders", isOn: $notificationsEnabled)
                .onChange(of: notificationsEnabled) { _, enabled in
                    if enabled {
                        Task { notificationsEnabled = await NotificationService.requestAuthorization() }
                    } else {
                        NotificationService.cancelAll()
                    }
                }
        }
    }

    private func checkNotificationStatus() async {
        let settings = await UNUserNotificationCenter.current().notificationSettings()
        notificationsEnabled = settings.authorizationStatus == .authorized
    }
}
