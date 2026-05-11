import SwiftData
import Foundation

@Model
final class TaskCompletion {
    var id: UUID
    var taskDefinitionID: String
    var completedAt: Date
    var completedByMemberID: String?
    var notes: String?

    init(taskDefinitionID: String, completedByMemberID: String? = nil, notes: String? = nil) {
        self.id                  = UUID()
        self.taskDefinitionID    = taskDefinitionID
        self.completedAt         = .now
        self.completedByMemberID = completedByMemberID
        self.notes               = notes
    }
}
