import SwiftData
import Foundation

@Model
final class UserProfile {
    var id: UUID
    var homeTypeRaw: String
    var ownershipRaw: String
    var climateRegionRaw: String
    var yardSizeRaw: String
    var petsRaw: String
    var featuresRaw: [String]
    var onboardingComplete: Bool
    var createdAt: Date
    var updatedAt: Date
    var notificationHour: Int

    init(
        homeType: HomeType,
        ownership: Ownership,
        climateRegion: ClimateRegion,
        yardSize: YardSize,
        pets: PetType,
        features: [HomeFeature]
    ) {
        self.id                 = UUID()
        self.homeTypeRaw        = homeType.rawValue
        self.ownershipRaw       = ownership.rawValue
        self.climateRegionRaw   = climateRegion.rawValue
        self.yardSizeRaw        = yardSize.rawValue
        self.petsRaw            = pets.rawValue
        self.featuresRaw        = features.map(\.rawValue)
        self.onboardingComplete = false
        self.createdAt          = .now
        self.updatedAt          = .now
        self.notificationHour   = 8
    }

    var homeType: HomeType {
        get { HomeType(rawValue: homeTypeRaw) ?? .singleFamily }
        set { homeTypeRaw = newValue.rawValue; updatedAt = .now }
    }

    var ownership: Ownership {
        get { Ownership(rawValue: ownershipRaw) ?? .own }
        set { ownershipRaw = newValue.rawValue; updatedAt = .now }
    }

    var climateRegion: ClimateRegion {
        get { ClimateRegion(rawValue: climateRegionRaw) ?? .northeast }
        set { climateRegionRaw = newValue.rawValue; updatedAt = .now }
    }

    var yardSize: YardSize {
        get { YardSize(rawValue: yardSizeRaw) ?? .none }
        set { yardSizeRaw = newValue.rawValue; updatedAt = .now }
    }

    var pets: PetType {
        get { PetType(rawValue: petsRaw) ?? .none }
        set { petsRaw = newValue.rawValue; updatedAt = .now }
    }

    var features: [HomeFeature] {
        get { featuresRaw.compactMap { HomeFeature(rawValue: $0) } }
        set { featuresRaw = newValue.map(\.rawValue); updatedAt = .now }
    }

    func hasFeature(_ feature: HomeFeature) -> Bool {
        features.contains(feature)
    }
}
