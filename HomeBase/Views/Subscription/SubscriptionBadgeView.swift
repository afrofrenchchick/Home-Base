import SwiftUI

struct SubscriptionBadgeView: View {
    let tier: SubscriptionTier

    var body: some View {
        if tier != .free {
            Text(tier == .family ? "Family" : "Premium")
                .font(.caption2.bold())
                .padding(.horizontal, 8)
                .padding(.vertical, 3)
                .background(.tint, in: Capsule())
                .foregroundStyle(.white)
        }
    }
}
