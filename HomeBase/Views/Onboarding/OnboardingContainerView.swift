import SwiftUI
import SwiftData

struct OnboardingContainerView: View {
    @Environment(\.modelContext) private var context
    @State private var step = 0
    @State private var homeType: HomeType?  = nil
    @State private var ownership: Ownership? = nil
    @State private var yardSize: YardSize   = .none
    @State private var pets: PetType        = .none
    @State private var features: Set<HomeFeature> = []

    var body: some View {
        VStack(spacing: 0) {
            ProgressView(value: Double(step + 1), total: 5)
                .padding()

            TabView(selection: $step) {
                HomeTypeStepView(selection: $homeType).tag(0)
                OwnershipStepView(selection: $ownership).tag(1)
                YardStepView(selection: $yardSize).tag(2)
                PetsStepView(selection: $pets).tag(3)
                FeaturesStepView(selection: $features).tag(4)
            }
            .tabViewStyle(.page(indexDisplayMode: .never))
            .animation(.easeInOut, value: step)

            HStack {
                if step > 0 {
                    Button("Back") { step -= 1 }
                        .buttonStyle(.bordered)
                }
                Spacer()
                if step < 4 {
                    Button("Next") { step += 1 }
                        .buttonStyle(.borderedProminent)
                        .disabled(!canAdvance)
                } else {
                    Button("Get Started") { finish() }
                        .buttonStyle(.borderedProminent)
                        .disabled(!canAdvance)
                }
            }
            .padding()
        }
    }

    private var canAdvance: Bool {
        switch step {
        case 0: return homeType  != nil
        case 1: return ownership != nil
        default: return true
        }
    }

    private func finish() {
        _ = SeedData.createProfile(
            context: context,
            homeType: homeType ?? .singleFamily,
            ownership: ownership ?? .own,
            yardSize: yardSize,
            pets: pets,
            features: Array(features)
        )
        Task { await NotificationService.requestAuthorization() }
    }
}
