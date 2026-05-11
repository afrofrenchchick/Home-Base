import Foundation

enum TaskFilter {
    static func applicableTasks(
        for profile: UserProfile,
        tier: SubscriptionTier
    ) -> [TaskDefinition] {
        TaskLibrary.all.filter { passes($0, profile: profile, tier: tier) }
    }

    static func dueTodayTasks(
        for profile: UserProfile,
        completions: [TaskCompletion],
        tier: SubscriptionTier
    ) -> [TaskDefinition] {
        applicableTasks(for: profile, tier: tier)
            .filter { TaskScheduler.isDueToday($0, completions: completions) }
    }

    static func dueThisWeekTasks(
        for profile: UserProfile,
        completions: [TaskCompletion],
        tier: SubscriptionTier
    ) -> [TaskDefinition] {
        applicableTasks(for: profile, tier: tier)
            .filter { TaskScheduler.isDueThisWeek($0, completions: completions) }
    }

    static func groupedByCategory(
        for profile: UserProfile,
        tier: SubscriptionTier
    ) -> [(TaskCategory, [TaskDefinition])] {
        let tasks = applicableTasks(for: profile, tier: tier)
        let grouped = Dictionary(grouping: tasks, by: \.category)
        return TaskCategory.allCases.compactMap { cat in
            guard let items = grouped[cat], !items.isEmpty else { return nil }
            return (cat, items)
        }
    }

    // MARK: - Private

    private static func passes(
        _ task: TaskDefinition,
        profile: UserProfile,
        tier: SubscriptionTier
    ) -> Bool {
        // Subscription gate
        if !task.isFreeTier && !tier.isPaid { return false }

        // Home type gate
        if let types = task.applicableHomeTypes, !types.contains(profile.homeType) {
            return false
        }

        // Ownership gate
        if let ownership = task.ownershipRequired, profile.ownership != ownership {
            return false
        }

        // Climate region gate
        if let regions = task.climateRegions, !regions.contains(profile.climateRegion) {
            return false
        }

        // Yard size gate
        if let minYard = task.minYardSize {
            if profile.yardSize.rank < minYard.rank { return false }
        }

        // Pets gate — requiresPets: true = must have pets, false = must NOT have pets, nil = either
        if let needsPets = task.requiresPets {
            if needsPets && !profile.pets.hasPets { return false }
            if !needsPets && profile.pets.hasPets { return false }
        }

        // Feature gate — all required features must be present
        for feature in task.requiredFeatures {
            if !profile.hasFeature(feature) { return false }
        }

        return true
    }
}
