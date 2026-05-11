import StoreKit
import Observation

@Observable
final class SubscriptionService {
    static let singleProductID = "com.homebase.app.single"
    static let familyProductID = "com.homebase.app.family"
    static let allProductIDs   = [singleProductID, familyProductID]

    private(set) var products: [Product] = []
    private(set) var isLoading = false

    private var transactionListener: Task<Void, Error>?
    private weak var status: SubscriptionStatus?

    init(status: SubscriptionStatus) {
        self.status = status
        transactionListener = listenForTransactions()
    }

    func loadProducts() async {
        isLoading = true
        defer { isLoading = false }
        products = (try? await Product.products(for: Self.allProductIDs)) ?? []
    }

    func purchase(_ product: Product) async throws {
        let result = try await product.purchase()
        switch result {
        case .success(let verification):
            let transaction = try verification.payloadValue
            await transaction.finish()
            await updateStatus(for: transaction.productID)
        case .userCancelled, .pending:
            break
        @unknown default:
            break
        }
    }

    func restorePurchases() async {
        for await result in Transaction.currentEntitlements {
            if let transaction = try? result.payloadValue {
                await updateStatus(for: transaction.productID)
            }
        }
    }

    @MainActor
    private func updateStatus(for productID: String) {
        if productID == Self.familyProductID {
            status?.currentTier = .family
            status?.familyShareEnabled = true
        } else if productID == Self.singleProductID {
            if status?.currentTier != .family {
                status?.currentTier = .singleUser
            }
        }
    }

    private func listenForTransactions() -> Task<Void, Error> {
        Task.detached { [weak self] in
            for await result in Transaction.updates {
                if let transaction = try? result.payloadValue {
                    await self?.updateStatus(for: transaction.productID)
                    await transaction.finish()
                }
            }
        }
    }

    var singleProduct: Product? { products.first { $0.id == Self.singleProductID } }
    var familyProduct: Product? { products.first { $0.id == Self.familyProductID } }
}
