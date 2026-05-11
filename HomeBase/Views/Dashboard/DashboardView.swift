import SwiftUI
import SwiftData

struct DashboardView: View {
    @Environment(\.modelContext) private var context
    @Environment(SubscriptionStatus.self) private var subscriptionStatus
    @Query private var profiles: [UserProfile]
    @Query private var completions: [TaskCompletion]

    private var profile: UserProfile? { profiles.first }
    private var season: Season { Season.current }

    private var applicableTasks: [TaskDefinition] {
        guard let profile else { return [] }
        return TaskFilter.applicableTasks(for: profile, tier: subscriptionStatus.currentTier)
    }

    private var todayTasks: [TaskDefinition] {
        applicableTasks.filter { TaskScheduler.isDueToday($0, completions: completions) }
    }

    var body: some View {
        NavigationStack {
            ScrollView {
                LazyVStack(alignment: .leading, spacing: 20) {
                    SeasonBannerView(season: season)

                    todaySection

                    UpcomingTasksView(
                        tasks: applicableTasks,
                        completions: completions,
                        onComplete: markComplete
                    )
                }
                .padding(.top)
            }
            .navigationTitle("HomeBase")
        }
    }

    @ViewBuilder
    private var todaySection: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text("Today")
                .font(.headline)
                .padding(.horizontal)

            if todayTasks.isEmpty {
                EmptyStateView(
                    systemImage: "checkmark.seal",
                    title: "All caught up!",
                    message: "No tasks due today. Enjoy your day."
                )
                .frame(maxWidth: .infinity)
                .padding()
            } else {
                ForEach(todayTasks) { task in
                    let completed = isCompletedToday(task)
                    NavigationLink(destination: TaskDetailView(task: task, completions: completions)) {
                        TaskCardView(task: task, isCompleted: completed) {
                            markComplete(task)
                        }
                        .padding(.horizontal)
                    }
                    .buttonStyle(.plain)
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

    private func markComplete(_ task: TaskDefinition) {
        let completion = TaskCompletion(taskDefinitionID: task.id)
        context.insert(completion)
        try? context.save()
    }
}
