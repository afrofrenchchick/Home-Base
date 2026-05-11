import SwiftUI

struct TaskHistoryView: View {
    let task: TaskDefinition
    let completions: [TaskCompletion]

    private var taskCompletions: [TaskCompletion] {
        completions
            .filter { $0.taskDefinitionID == task.id }
            .sorted { $0.completedAt > $1.completedAt }
    }

    var body: some View {
        List {
            if taskCompletions.isEmpty {
                Text("No completions recorded yet.")
                    .foregroundStyle(.secondary)
            } else {
                ForEach(taskCompletions) { record in
                    Label(
                        record.completedAt.formatted(date: .abbreviated, time: .shortened),
                        systemImage: "checkmark.circle"
                    )
                }
            }
        }
        .navigationTitle("History")
        .navigationBarTitleDisplayMode(.inline)
    }
}
