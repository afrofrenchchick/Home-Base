import Foundation

enum HomeType: String, Codable, CaseIterable, Identifiable {
    case apartment      = "Apartment"
    case condo          = "Condo"
    case townhouse      = "Townhouse"
    case singleFamily   = "Single-Family Home"
    case mobileHome     = "Mobile Home"

    var id: String { rawValue }

    var icon: String {
        switch self {
        case .apartment:    return "building.2"
        case .condo:        return "building"
        case .townhouse:    return "house.and.flag"
        case .singleFamily: return "house"
        case .mobileHome:   return "car.rear.and.tire.marks"
        }
    }

    var hasPrivateExterior: Bool {
        switch self {
        case .townhouse, .singleFamily, .mobileHome: return true
        case .apartment, .condo: return false
        }
    }
}

enum Ownership: String, Codable, CaseIterable, Identifiable {
    case own  = "Own"
    case rent = "Rent"
    var id: String { rawValue }
}

enum ClimateRegion: String, Codable, CaseIterable, Identifiable {
    case northeast = "Northeast"
    case southeast = "Southeast"
    case midwest   = "Midwest"
    case southwest = "Southwest"
    case west      = "West"
    case pacific   = "Pacific Northwest"
    case mountain  = "Mountain / High Desert"

    var id: String { rawValue }

    var icon: String {
        switch self {
        case .northeast: return "thermometer.snowflake"
        case .southeast: return "sun.max.trianglebadge.exclamationmark"
        case .midwest:   return "wind"
        case .southwest: return "sun.dust"
        case .west:      return "sun.max"
        case .pacific:   return "cloud.rain"
        case .mountain:  return "mountain.2"
        }
    }

    var hasFreezeRisk: Bool {
        switch self {
        case .northeast, .midwest, .mountain: return true
        case .southeast, .southwest, .west, .pacific: return false
        }
    }
}

enum YardSize: String, Codable, CaseIterable, Identifiable {
    case none   = "No Yard"
    case small  = "Small (patio / under ¼ acre)"
    case medium = "Medium (¼–1 acre)"
    case large  = "Large (1+ acres)"

    var id: String { rawValue }

    var icon: String {
        switch self {
        case .none:   return "xmark.circle"
        case .small:  return "leaf"
        case .medium: return "tree"
        case .large:  return "mountain.2"
        }
    }

    var hasYard: Bool { self != .none }

    var rank: Int {
        switch self {
        case .none:   return 0
        case .small:  return 1
        case .medium: return 2
        case .large:  return 3
        }
    }
}

enum PetType: String, Codable, CaseIterable, Identifiable {
    case none     = "No Pets"
    case dogs     = "Dogs"
    case cats     = "Cats"
    case multiple = "Dogs & Cats"

    var id: String { rawValue }

    var icon: String {
        switch self {
        case .none:     return "xmark.circle"
        case .dogs:     return "pawprint"
        case .cats:     return "pawprint.fill"
        case .multiple: return "hare"
        }
    }

    var hasPets: Bool { self != .none }
}

enum HomeFeature: String, Codable, CaseIterable, Identifiable {
    // Basic (shown in free-tier onboarding)
    case pool            = "Pool"
    case hotTub          = "Hot Tub / Spa"
    case garden          = "Vegetable Garden"
    case wellWater       = "Well Water"
    case septic          = "Septic System"
    case centralHVAC     = "Central HVAC"
    case woodFireplace   = "Wood-Burning Fireplace"
    case gasFireplace    = "Gas Fireplace"

    // Extended (shown in features step, available to all)
    case irrigationSystem    = "Irrigation System"
    case waterSoftener       = "Water Softener"
    case wholeHomeGenerator  = "Whole-Home Generator"
    case solarPanels         = "Solar Panels"
    case evCharger           = "EV Charger"
    case crawlSpace          = "Crawl Space"
    case attic               = "Attic"
    case heatPump            = "Heat Pump HVAC"

    var id: String { rawValue }

    var icon: String {
        switch self {
        case .pool:               return "water.waves"
        case .hotTub:             return "bubbles.and.smoke"
        case .garden:             return "carrot"
        case .wellWater:          return "drop"
        case .septic:             return "arrow.down.to.line"
        case .centralHVAC:        return "thermometer.medium"
        case .woodFireplace:      return "flame"
        case .gasFireplace:       return "flame.fill"
        case .irrigationSystem:   return "sprinkler.and.droplets"
        case .waterSoftener:      return "drop.triangle"
        case .wholeHomeGenerator: return "bolt.fill"
        case .solarPanels:        return "sun.max.circle"
        case .evCharger:          return "ev.charger"
        case .crawlSpace:         return "rectangle.split.1x2"
        case .attic:              return "house.lodge"
        case .heatPump:           return "arrow.up.arrow.down"
        }
    }
}

enum TaskCategory: String, Codable, CaseIterable, Identifiable {
    case cleaning       = "Cleaning"
    case lawnGarden     = "Lawn & Garden"
    case hvac           = "HVAC"
    case plumbing       = "Plumbing"
    case safety         = "Safety"
    case pestControl    = "Pest Control"
    case appliances     = "Appliances"
    case exterior       = "Exterior"
    case pool           = "Pool & Spa"
    case fireplace      = "Fireplace & Chimney"
    case energy         = "Energy"
    case seasonal       = "Seasonal"
    case interior       = "Interior"

    var id: String { rawValue }

    var icon: String {
        switch self {
        case .cleaning:    return "sparkles"
        case .lawnGarden:  return "leaf.fill"
        case .hvac:        return "thermometer.medium"
        case .plumbing:    return "drop.fill"
        case .safety:      return "checkmark.shield.fill"
        case .pestControl: return "ant.fill"
        case .appliances:  return "refrigerator"
        case .exterior:    return "house.fill"
        case .pool:        return "water.waves"
        case .fireplace:   return "flame.fill"
        case .energy:      return "bolt.fill"
        case .seasonal:    return "snowflake"
        case .interior:    return "sofa"
        }
    }
}

enum TaskFrequency: String, Codable, CaseIterable, Identifiable {
    case weekly    = "Weekly"
    case biWeekly  = "Bi-Weekly"
    case monthly   = "Monthly"
    case biannual  = "Bi-Annual"
    case quarterly = "Quarterly"
    case seasonal  = "Seasonal"
    case annual    = "Annual"

    var id: String { rawValue }

    var dayInterval: Int {
        switch self {
        case .weekly:    return 7
        case .biWeekly:  return 14
        case .monthly:   return 30
        case .biannual:  return 182
        case .quarterly: return 90
        case .seasonal:  return 90
        case .annual:    return 365
        }
    }
}

enum Season: String, Codable, CaseIterable, Identifiable {
    case spring    = "Spring"
    case summer    = "Summer"
    case fall      = "Fall"
    case winter    = "Winter"
    case yearRound = "Year-Round"

    var id: String { rawValue }

    static var current: Season {
        let month = Calendar.current.component(.month, from: .now)
        switch month {
        case 3...5:  return .spring
        case 6...8:  return .summer
        case 9...11: return .fall
        default:     return .winter
        }
    }

    var icon: String {
        switch self {
        case .spring:    return "leaf"
        case .summer:    return "sun.max"
        case .fall:      return "wind"
        case .winter:    return "snowflake"
        case .yearRound: return "arrow.clockwise"
        }
    }
}

enum SubscriptionTier: String, Codable {
    case free
    case singleUser
    case family

    var displayName: String {
        switch self {
        case .free:       return "Free"
        case .singleUser: return "Single"
        case .family:     return "Family"
        }
    }

    var isPaid: Bool { self != .free }
}
