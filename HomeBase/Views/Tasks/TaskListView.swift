import SwiftUI
import SwiftData

struct TaskListView: View {
    @Environment(\.modelContext) private var context
    @Environment(SubscriptionStatus.self) private var subscriptionStatus
    @Query private var profiles: [UserProfile]
    @Query private var completions: [TaskCompletion]
    @State private var selectedCategory: TaskCategory? = nil
    @State private var showPaywall = false

    private var profile: UserProfile? { profiles.first }

    private var unlockedTasks: [TaskDefinition] {
        guard let profile else { return [] }
        return TaskFilter.applicableTasks(for: profile, tier: subscriptionStatus.currentTier)
    }

    private var allTasksForProfile: [TaskDefinition] {
        guard let profile else { return [] }
        return TaskFilter.applicableTasks(for: profile, tier: .family)
    }

    private var filteredTasks: [TaskDefinition] {
        if let cat = selectedCategory {
            return allTasksForProfile.filter { $0.category == cat }
        }
        return allTasksForProfile
    }

    private var categories: [TaskCategory] {
        Array(Set(allTasksForProfile.map(\.category))).sorted { $0.rawValue < $1.rawValue }
    }

    var body: some View {
        NavigationStack {
            List {
                Picker("Category", selection: $selectedCategory) {
                    Text("All").tag(Optional<TaskCategory>.none)
                    ForEach(categories, id: \.self) { cat in
                        Text(cat.rawValue).tag(Optional(cat))
                    }
                }
                .pickerStyle(.menu)

                ForEach(filteredTasks) { task in
                    let isLocked = !unlockedTasks.contains(task)
                    if isLocked {
                        lockedRow(task)
                    } else {
                        NavigationLink(destination: TaskDetailView(task: task, completions: completions)) {
                            TaskCardView(task: task, isCompleted: isCompletedToday(task)) {
                                markComplete(task)
                            }
                        }
                        .buttonStyle(.plain)
                    }
                }
            }
            .listStyle(.plain)
            .navigationTitle("All Tasks")
            .sheet(isPresented: $showPaywall) {
                PaywallView()
            }
        }
    }

    private func lockedRow(_ task: TaskDefinition) -> some View {
        Button {
            showPaywall = true
        } label: {
            HStack {
                TaskCardView(task: task, isCompleted: false, onComplete: {})
                    .allowsHitTesting(false)
                Image(systemName: "lock.fill")
                    .foregroundStyle(.secondary)
            }
        }
        .buttonStyle(.plain)
        .opacity(0.55)
    }

    private func isCompletedToday(_ task: TaskDefinition) -> Bool {
        let cal = Calendar.current
        return completions.contains {
            $0.taskDefinitionID == task.id && cal.isDateInToday($0.completedAt)
        }
    }

    private func markComplete(_ task: TaskDefinition) {
        let record = TaskCompletion(taskDefinitionID: task.id)
        context.insert(record)
        try? context.save()
    }
}
