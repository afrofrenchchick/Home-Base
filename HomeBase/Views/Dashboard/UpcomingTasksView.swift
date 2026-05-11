import SwiftUI
import SwiftData

struct UpcomingTasksView: View {
    let tasks: [TaskDefinition]
    let completions: [TaskCompletion]
    let onComplete: (TaskDefinition) -> Void

    private var upcomingTasks: [TaskDefinition] {
        tasks.filter { TaskScheduler.isDueThisWeek($0, completions: completions) }
    }

    var body: some View {
        if upcomingTasks.isEmpty { EmptyView() }
        else {
            VStack(alignment: .leading, spacing: 4) {
                Text("Coming Up This Week")
                    .font(.headline)
                    .padding(.horizontal)

                ForEach(upcomingTasks) { task in
                    let completed = isCompletedToday(task)
                    TaskCardView(task: task, isCompleted: completed) {
                        onComplete(task)
                    }
                    .padding(.horizontal)
                    Divider().padding(.leading, 58)
                }
            }
        }
    }

    private func isCompletedToday(_ task: TaskDefinition) -> Bool {
        let cal = Calendar.current
        return completions.contains {
            $0.taskDefinitionID == task.id && cal.isDateInToday($0.completedAt)
        }
    }
}
