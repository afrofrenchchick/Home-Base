import UserNotifications
import Foundation

enum NotificationService {
    static func requestAuthorization() async -> Bool {
        let center = UNUserNotificationCenter.current()
        return (try? await center.requestAuthorization(options: [.alert, .badge, .sound])) ?? false
    }

    static func scheduleTaskReminders(
        tasks: [TaskDefinition],
        completions: [TaskCompletion],
        hour: Int
    ) {
        let center = UNUserNotificationCenter.current()
        center.removeAllPendingNotificationRequests()

        let dueSoon = tasks.filter {
            TaskScheduler.isDueToday($0, completions: completions) ||
            TaskScheduler.isDueThisWeek($0, completions: completions)
        }

        for task in dueSoon.prefix(20) {
            let content = UNMutableNotificationContent()
            content.title = "HomeBase"
            content.body  = "\(task.title) is due"
            content.sound = .default

            var components = DateComponents()
            components.hour   = hour
            components.minute = 0
            let trigger = UNCalendarNotificationTrigger(dateMatching: components, repeats: false)
            let request = UNNotificationRequest(identifier: task.id, content: content, trigger: trigger)
            center.add(request)
        }
    }

    static func cancelAll() {
        UNUserNotificationCenter.current().removeAllPendingNotificationRequests()
    }
}
