import SwiftData
import Foundation

enum SeedData {
    static func createProfile(
        context: ModelContext,
        homeType: HomeType,
        ownership: Ownership,
        yardSize: YardSize,
        pets: PetType,
        features: [HomeFeature]
    ) -> UserProfile {
        let profile = UserProfile(
            homeType: homeType,
            ownership: ownership,
            climateRegion: .northeast,
            yardSize: yardSize,
            pets: pets,
            features: features
        )
        profile.onboardingComplete = true
        context.insert(profile)
        try? context.save()
        return profile
    }
}
