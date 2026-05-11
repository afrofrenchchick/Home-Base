import SwiftUI
import SwiftData

struct HomeProfileView: View {
    @Environment(\.modelContext) private var context
    @Bindable var profile: UserProfile

    var body: some View {
        Form {
            Section("Home") {
                Picker("Home Type", selection: $profile.homeType) {
                    ForEach(HomeType.allCases) { t in
                        Text(t.rawValue).tag(t)
                    }
                }
                Picker("Ownership", selection: $profile.ownership) {
                    Text("Own").tag(Ownership.own)
                    Text("Rent").tag(Ownership.rent)
                }
            }

            Section("Yard") {
                Picker("Yard Size", selection: $profile.yardSize) {
                    ForEach(YardSize.allCases) { s in
                        Text(s.rawValue).tag(s)
                    }
                }
            }

            Section("Pets") {
                Picker("Pets", selection: $profile.pets) {
                    ForEach(PetType.allCases) { p in
                        Text(p.rawValue).tag(p)
                    }
                }
            }

            Section("Special Features") {
                ForEach(HomeFeature.allCases) { feature in
                    Toggle(feature.rawValue, isOn: featureBinding(feature))
                }
            }

            Section("Notifications") {
                Stepper("Daily reminder at \(profile.notificationHour):00",
                        value: $profile.notificationHour,
                        in: 6...22)
                    .onChange(of: profile.notificationHour) { _, _ in
                        try? context.save()
                    }
            }
        }
        .navigationTitle("Home Profile")
        .navigationBarTitleDisplayMode(.inline)
    }

    private func featureBinding(_ feature: HomeFeature) -> Binding<Bool> {
        Binding(
            get: { profile.hasFeature(feature) },
            set: { enabled in
                var current = profile.features
                if enabled { current.append(feature) }
                else       { current.removeAll { $0 == feature } }
                profile.features = current
                try? context.save()
            }
        )
    }
}
