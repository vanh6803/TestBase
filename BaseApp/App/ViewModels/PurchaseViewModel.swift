import Foundation
import StoreKit

/// Global-scope: In-App Purchase bằng StoreKit 2 (`Product`, `Transaction`, `AppStore`).
/// Instance do `RootView` giữ, khởi chạy (`start()`) trong route `.splash`.
@MainActor
final class PurchaseViewModel: ObservableObject {
    /// Sản phẩm lấy từ App Store, sắp theo giá tăng dần.
    @Published private(set) var products: [Product] = []
    /// Product ID mà người dùng đang có quyền (non-consumable, subscription còn hạn).
    @Published private(set) var purchasedProductIDs: Set<String> = []
    /// Trạng thái gói subscription đang có hiệu lực (nếu có).
    @Published private(set) var subscriptionState: Product.SubscriptionInfo.RenewalState?
    @Published private(set) var isProcessing = false
    @Published var errorMessage: String?

    var isPremium: Bool { !purchasedProductIDs.isEmpty }

    var subscriptions: [Product] { products.filter { $0.type == .autoRenewable } }
    var nonConsumables: [Product] { products.filter { $0.type == .nonConsumable } }
    var consumables: [Product] { products.filter { $0.type == .consumable } }

    private let productIDs: [String]
    private var updatesTask: Task<Void, Never>?

    init(productIDs: [String] = Constants.Purchase.productIDs) {
        self.productIDs = productIDs
    }

    deinit {
        updatesTask?.cancel()
    }

    // MARK: - Public

    /// Gọi lúc khởi động: lắng nghe giao dịch, tải sản phẩm và quyền đã mua.
    func start() async {
        listenForTransactions()
        await loadProducts()
        await refreshEntitlements()
    }

    func product(for id: String) -> Product? {
        products.first { $0.id == id }
    }

    func isPurchased(_ productID: String) -> Bool {
        purchasedProductIDs.contains(productID)
    }

    func loadProducts() async {
        guard !productIDs.isEmpty else { return }
        do {
            products = try await Product.products(for: productIDs)
                .sorted { $0.price < $1.price }
        } catch {
            AppLogger.error("Load products failed: \(error)", category: .app)
        }
    }

    /// Mua một sản phẩm. Trả về `true` nếu giao dịch thành công và đã được xác minh.
    @discardableResult
    func purchase(_ product: Product) async -> Bool {
        isProcessing = true
        defer { isProcessing = false }

        do {
            switch try await product.purchase() {
            case .success(let verification):
                let transaction = try verified(verification)
                await transaction.finish()
                await refreshEntitlements()
                return true
            case .pending:
                // Chờ phụ huynh duyệt (Ask to Buy) hoặc SCA; kết quả sẽ đến qua `Transaction.updates`.
                return false
            case .userCancelled:
                return false
            @unknown default:
                return false
            }
        } catch {
            errorMessage = "purchase.failed".localized
            AppLogger.error("Purchase failed: \(error)", category: .app)
            return false
        }
    }

    /// Đồng bộ lại giao dịch với App Store (nút "Khôi phục giao dịch").
    func restore() async {
        isProcessing = true
        defer { isProcessing = false }

        do {
            try await AppStore.sync()
            await refreshEntitlements()
        } catch {
            errorMessage = "purchase.restore_failed".localized
            AppLogger.error("Restore failed: \(error)", category: .app)
        }
    }

    // MARK: - Private

    private func refreshEntitlements() async {
        var ids = Set<String>()
        for await result in Transaction.currentEntitlements {
            guard let transaction = try? verified(result), transaction.revocationDate == nil else { continue }
            if let expiration = transaction.expirationDate, expiration < Date() { continue }
            ids.insert(transaction.productID)
        }
        purchasedProductIDs = ids
        await refreshSubscriptionState()
    }

    private func refreshSubscriptionState() async {
        guard let subscription = subscriptions.first?.subscription,
              let statuses = try? await subscription.status else {
            subscriptionState = nil
            return
        }
        // Một nhóm subscription có thể có nhiều status (Family Sharing); lấy trạng thái tốt nhất.
        let states = statuses.map(\.state)
        subscriptionState = states.first { $0 == .subscribed }
            ?? states.first { $0 == .inGracePeriod }
            ?? states.first { $0 == .inBillingRetryPeriod }
            ?? states.first
    }

    private func listenForTransactions() {
        guard updatesTask == nil else { return }
        updatesTask = Task { [weak self] in
            for await result in Transaction.updates {
                guard let self else { return }
                if let transaction = try? self.verified(result) {
                    await transaction.finish()
                    await self.refreshEntitlements()
                }
            }
        }
    }

    private func verified<T>(_ result: VerificationResult<T>) throws -> T {
        switch result {
        case .verified(let value): return value
        case .unverified(_, let error): throw error
        }
    }
}
