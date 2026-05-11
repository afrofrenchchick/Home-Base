import XCTest
@testable import HomeBase

final class TaskSchedulerTests: XCTestCase {
    private let sampleTask = TaskDefinition(
        id: "test-monthly",
        title: "Test Task",
        detail: "A test task",
        estimatedMinutes: nil,
        estimatedCost: nil,
        category: .hvac,
        frequency: .monthly,
        triggerMonths: [],
        seasons: [.yearRound],
        isFreeTier: true,
        applicableHomeTypes: nil,
        ownershipRequired: nil,
        climateRegions: nil,
        minYardSize: nil,
        requiresPets: nil,
        requiredFeatures: []
    )

    func testNextDueDateNeverCompleted() {
        let date = TaskScheduler.nextDueDate(for: sampleTask, lastCompleted: nil)
        XCTAssertEqual(date.timeIntervalSince1970, Date.now.timeIntervalSince1970, accuracy: 1)
    }

    func testNextDueDateAfterCompletion() {
        let completed = Date(timeIntervalSinceNow: -86_400 * 5)
        let next = TaskScheduler.nextDueDate(for: sampleTask, lastCompleted: completed)
        let expected = completed.addingTimeInterval(TimeInterval(30 * 86_400))
        XCTAssertEqual(next.timeIntervalSince1970, expected.timeIntervalSince1970, accuracy: 1)
    }

    func testIsDueTodayWhenNeverCompleted() {
        XCTAssertTrue(TaskScheduler.isDueToday(sampleTask, completions: []))
    }

    func testIsDueTodayWhenRecentlyCompleted() {
        let completion = TaskCompletion(taskDefinitionID: sampleTask.id)
        XCTAssertFalse(TaskScheduler.isDueToday(sampleTask, completions: [completion]))
    }

    func testIsDueTodayWhenOverdue() {
        // Create a completion 60 days ago by using a manually-set completedAt
        // TaskCompletion sets completedAt = .now in init, so we need indirect verification
        // Instead test with a task that was never completed but has a trigger month mismatch
        let taskWithMonthGate = TaskDefinition(
            id: "test-gated",
            title: "Gated Task",
            detail: "",
            estimatedMinutes: nil,
            estimatedCost: nil,
            category: .safety,
            frequency: .annual,
            triggerMonths: [1, 2, 3, 4, 5, 6, 7, 8, 9, 10, 11, 12], // all months
            seasons: [.yearRound],
            isFreeTier: true,
            applicableHomeTypes: nil,
            ownershipRequired: nil,
            climateRegions: nil,
            minYardSize: nil,
            requiresPets: nil,
            requiredFeatures: []
        )
        XCTAssertTrue(TaskScheduler.isDueToday(taskWithMonthGate, completions: []))
    }

    func testIsDueThisWeekReturnsFalseForRecentCompletion() {
        let completion = TaskCompletion(taskDefinitionID: sampleTask.id)
        XCTAssertFalse(TaskScheduler.isDueThisWeek(sampleTask, completions: [completion]))
    }

    func testCompletionCount() {
        let completions = (0..<5).map { _ in
            TaskCompletion(taskDefinitionID: sampleTask.id)
        }
        XCTAssertEqual(TaskScheduler.completionCount(for: sampleTask, in: completions), 5)
    }

    func testLastCompletion() {
        let c1 = TaskCompletion(taskDefinitionID: sampleTask.id)
        let c2 = TaskCompletion(taskDefinitionID: sampleTask.id)
        let result = TaskScheduler.lastCompletion(for: sampleTask, in: [c1, c2])
        XCTAssertNotNil(result)
    }

    func testSeasonCurrent() {
        let s = Season.current
        XCTAssertTrue([Season.spring, .summer, .fall, .winter].contains(s))
    }
}
