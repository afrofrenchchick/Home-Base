import Foundation
import Observation

@Observable
final class SubscriptionStatus {
    var currentTier: SubscriptionTier = .free
    var expirationDate: Date?
    var familyShareEnabled: Bool = false

    var isActive: Bool { currentTier.isPaid }
}
