import SwiftUI
import StoreKit

struct PaywallView: View {
    @Environment(\.dismiss) private var dismiss
    @Environment(SubscriptionStatus.self) private var subscriptionStatus
    @State private var service: SubscriptionService?
    @State private var isPurchasing = false
    @State private var errorMessage: String?

    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 28) {
                    header

                    featureList

                    if let svc = service {
                        productButtons(svc)
                    } else {
                        ProgressView()
                    }

                    Button("Restore Purchases") {
                        Task { await service?.restorePurchases() }
                    }
                    .font(.footnote)
                    .foregroundStyle(.secondary)

                    if let msg = errorMessage {
                        Text(msg).foregroundStyle(.red).font(.caption)
                    }
                }
                .padding()
            }
            .navigationTitle("Upgrade")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Close") { dismiss() }
                }
            }
            .task {
                let svc = SubscriptionService(status: subscriptionStatus)
                service = svc
                await svc.loadProducts()
            }
        }
    }

    private var header: some View {
        VStack(spacing: 12) {
            Image(systemName: "house.badge.checkmark")
                .font(.system(size: 64))
                .foregroundStyle(.tint)
            Text("Unlock All Home Tasks")
                .font(.title2.bold())
            Text("Seasonal, quarterly, and feature-specific tasks to keep your home in top shape.")
                .multilineTextAlignment(.center)
                .foregroundStyle(.secondary)
        }
    }

    private var featureList: some View {
        VStack(alignment: .leading, spacing: 14) {
            ForEach(features, id: \.0) { (icon, text) in
                Label(text, systemImage: icon)
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding()
        .background(.regularMaterial, in: RoundedRectangle(cornerRadius: 14))
    }

    private let features: [(String, String)] = [
        ("calendar.badge.checkmark", "Seasonal maintenance reminders"),
        ("sparkles",                 "Deep cleaning tasks"),
        ("leaf",                     "Yard & garden care"),
        ("person.2",                 "Family sharing (up to 6 members)"),
        ("bell.badge",               "Smart push notifications"),
    ]

    @ViewBuilder
    private func productButtons(_ svc: SubscriptionService) -> some View {
        VStack(spacing: 12) {
            if let single = svc.singleProduct {
                purchaseButton(product: single, svc: svc, subtitle: "Single user")
            }
            if let family = svc.familyProduct {
                purchaseButton(product: family, svc: svc, subtitle: "Up to 6 family members")
            }
        }
    }

    private func purchaseButton(product: Product, svc: SubscriptionService, subtitle: String) -> some View {
        Button {
            Task {
                isPurchasing = true
                do    { try await svc.purchase(product) }
                catch { errorMessage = error.localizedDescription }
                isPurchasing = false
                if subscriptionStatus.isActive { dismiss() }
            }
        } label: {
            VStack(spacing: 4) {
                Text(product.displayName)
                    .font(.headline)
                Text("\(product.displayPrice)/month · \(subtitle)")
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }
            .frame(maxWidth: .infinity)
            .padding()
            .background(.tint, in: RoundedRectangle(cornerRadius: 14))
            .foregroundStyle(.white)
        }
        .disabled(isPurchasing)
    }
}
