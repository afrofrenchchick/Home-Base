import SwiftUI
import SwiftData

struct TaskDetailView: View {
    @Environment(\.modelContext) private var context
    let task: TaskDefinition
    let completions: [TaskCompletion]

    private var lastCompletion: TaskCompletion? {
        TaskScheduler.lastCompletion(for: task, in: completions)
    }

    private var isCompletedToday: Bool {
        let cal = Calendar.current
        return completions.contains {
            $0.taskDefinitionID == task.id && cal.isDateInToday($0.completedAt)
        }
    }

    var body: some View {
        List {
            Section {
                Text(task.detail)
                    .font(.body)
            }

            if let minutes = task.estimatedMinutes {
                Section("Details") {
                    LabeledContent("Est. time", value: "\(minutes) min")
                    if let cost = task.estimatedCost {
                        LabeledContent("Est. cost", value: cost)
                    }
                }
            }

            Section("Frequency") {
                LabeledContent("Schedule", value: task.frequency.rawValue)
                if let last = lastCompletion {
                    LabeledContent("Last done", value: last.completedAt.formatted(date: .abbreviated, time: .omitted))
                }
                LabeledContent("Times completed", value: "\(TaskScheduler.completionCount(for: task, in: completions))")
            }

            Section {
                NavigationLink("View History") {
                    TaskHistoryView(task: task, completions: completions)
                }
            }
        }
        .navigationTitle(task.title)
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .primaryAction) {
                Button(isCompletedToday ? "Done Today" : "Mark Complete") {
                    markComplete()
                }
                .disabled(isCompletedToday)
            }
        }
    }

    private func markComplete() {
        let generator = UIImpactFeedbackGenerator(style: .medium)
        generator.impactOccurred()
        let record = TaskCompletion(taskDefinitionID: task.id)
        context.insert(record)
        try? context.save()
    }
}
