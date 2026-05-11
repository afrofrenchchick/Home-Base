import SwiftUI
import SwiftData

@main
struct HomeBaseApp: App {
    private let subscriptionStatus = SubscriptionStatus()

    private var sharedModelContainer: ModelContainer = {
        let schema = Schema([UserProfile.self, TaskCompletion.self, HouseholdMember.self])
        let config = ModelConfiguration(schema: schema, isStoredInMemoryOnly: false)
        return try! ModelContainer(for: schema, configurations: config)
    }()

    var body: some Scene {
        WindowGroup {
            RootView()
                .environment(subscriptionStatus)
        }
        .modelContainer(sharedModelContainer)
    }
}

private struct RootView: View {
    @Query private var profiles: [UserProfile]

    var body: some View {
        if profiles.first?.onboardingComplete == true {
            MainTabView()
        } else {
            OnboardingContainerView()
        }
    }
}
