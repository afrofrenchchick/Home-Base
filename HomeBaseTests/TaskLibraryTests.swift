import XCTest
@testable import HomeBase

final class TaskLibraryTests: XCTestCase {
    func testLibraryHasAtLeastFortyTasks() {
        XCTAssertGreaterThanOrEqual(TaskLibrary.all.count, 40)
    }

    func testAllTaskIDsAreUnique() {
        let ids = TaskLibrary.all.map(\.id)
        XCTAssertEqual(ids.count, Set(ids).count, "Duplicate task IDs found")
    }

    func testFreeTierTasksExist() {
        XCTAssertTrue(TaskLibrary.all.contains { $0.isFreeTier })
    }

    func testPaidTasksExist() {
        XCTAssertTrue(TaskLibrary.all.contains { !$0.isFreeTier })
    }

    func testFilterFreeTierOnlyReturnsFreeTasksForBaseProfile() {
        let profile = makeProfile()
        let tasks = TaskFilter.applicableTasks(for: profile, tier: .free)
        XCTAssertTrue(tasks.allSatisfy(\.isFreeTier))
    }

    func testFilterPaidTierReturnsMoreTasksThanFree() {
        let profile = makeProfile(features: [.pool])
        let free = TaskFilter.applicableTasks(for: profile, tier: .free)
        let paid = TaskFilter.applicableTasks(for: profile, tier: .singleUser)
        XCTAssertGreaterThan(paid.count, free.count)
    }

    func testConditionGatePoolTask() {
        let withPool    = makeProfile(features: [.pool])
        let withoutPool = makeProfile(features: [])
        let poolTasks   = TaskFilter.applicableTasks(for: withPool,    tier: .singleUser)
        let noPoolTasks = TaskFilter.applicableTasks(for: withoutPool, tier: .singleUser)
        XCTAssertTrue( poolTasks.contains   { $0.id == "pool-open" })
        XCTAssertFalse(noPoolTasks.contains { $0.id == "pool-open" })
    }

    func testYardConditionFiltersCorrectly() {
        let withYard    = makeProfile(yardSize: .medium)
        let withoutYard = makeProfile(yardSize: .none)
        let yardTasks    = TaskFilter.applicableTasks(for: withYard,    tier: .singleUser)
        let noYardTasks  = TaskFilter.applicableTasks(for: withoutYard, tier: .singleUser)
        XCTAssertTrue( yardTasks.contains   { $0.id == "yard-lawn-overseed-fall" })
        XCTAssertFalse(noYardTasks.contains { $0.id == "yard-lawn-overseed-fall" })
    }

    // MARK: - Helpers

    private func makeProfile(
        yardSize: YardSize = .none,
        features: [HomeFeature] = []
    ) -> UserProfile {
        UserProfile(
            homeType: .singleFamily,
            ownership: .own,
            climateRegion: .northeast,
            yardSize: yardSize,
            pets: .none,
            features: features
        )
    }
}
