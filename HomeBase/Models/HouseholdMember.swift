import SwiftData
import Foundation

@Model
final class HouseholdMember {
    var id: UUID
    var cloudKitRecordName: String?
    var displayName: String
    var isCurrentUser: Bool
    var joinedAt: Date

    init(displayName: String, cloudKitRecordName: String? = nil, isCurrentUser: Bool = false) {
        self.id                  = UUID()
        self.displayName         = displayName
        self.cloudKitRecordName  = cloudKitRecordName
        self.isCurrentUser       = isCurrentUser
        self.joinedAt            = .now
    }
}
