import Foundation

struct TaskDefinition: Identifiable, Hashable {
    let id: String
    let title: String
    let detail: String
    let estimatedMinutes: Int?
    let estimatedCost: String?
    let category: TaskCategory
    let frequency: TaskFrequency
    let triggerMonths: [Int]
    let seasons: Set<Season>
    let isFreeTier: Bool

    // Filtering conditions — nil means "not evaluated / applies to all"
    let applicableHomeTypes: [HomeType]?
    let ownershipRequired: Ownership?
    let climateRegions: [ClimateRegion]?
    let minYardSize: YardSize?
    let requiresPets: Bool?
    let requiredFeatures: [HomeFeature]

    static func == (lhs: TaskDefinition, rhs: TaskDefinition) -> Bool { lhs.id == rhs.id }
    func hash(into hasher: inout Hasher) { hasher.combine(id) }
}
