import Foundation

enum TaskScheduler {
    static func nextDueDate(
        for task: TaskDefinition,
        lastCompleted: Date?,
        referenceDate: Date = .now
    ) -> Date {
        guard let last = lastCompleted else { return referenceDate }
        let interval = TimeInterval(task.frequency.dayInterval * 86_400)
        let next = last.addingTimeInterval(interval)
        // If next is in the past, it's overdue — surface it now
        return next < referenceDate ? referenceDate : next
    }

    static func isDueToday(_ task: TaskDefinition, completions: [TaskCompletion]) -> Bool {
        let cal = Calendar.current
        let last = lastCompletion(for: task, in: completions)?.completedAt
        let next = nextDueDate(for: task, lastCompleted: last)

        // Month-gated tasks: only surface during their trigger months
        if !task.triggerMonths.isEmpty {
            let currentMonth = cal.component(.month, from: .now)
            guard task.triggerMonths.contains(currentMonth) else { return false }
        }

        return cal.isDateInToday(next) || next < .now
    }

    static func isDueThisWeek(_ task: TaskDefinition, completions: [TaskCompletion]) -> Bool {
        let cal = Calendar.current
        guard let weekEnd = cal.date(byAdding: .day, value: 7, to: .now) else { return false }
        let last = lastCompletion(for: task, in: completions)?.completedAt
        let next = nextDueDate(for: task, lastCompleted: last)

        if !task.triggerMonths.isEmpty {
            let currentMonth = cal.component(.month, from: .now)
            guard task.triggerMonths.contains(currentMonth) else { return false }
        }

        return next > .now && next <= weekEnd
    }

    static func lastCompletion(for task: TaskDefinition, in completions: [TaskCompletion]) -> TaskCompletion? {
        completions
            .filter { $0.taskDefinitionID == task.id }
            .max(by: { $0.completedAt < $1.completedAt })
    }

    static func completionCount(for task: TaskDefinition, in completions: [TaskCompletion]) -> Int {
        completions.filter { $0.taskDefinitionID == task.id }.count
    }
}
