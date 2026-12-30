import Foundation
import StoreKit

@objc(TwilightPremiumStore)
final class TwilightPremiumStore: NSObject {
    @objc static let monthlyProductID = "qmvxtrnplkzawfys"
    @objc static let annualProductID = "hzkqvnmtyrplcwfa"

    private static var updatesStarted = false

    @objc class func startObservingTransactions() {
        guard !updatesStarted else { return }
        updatesStarted = true
        Task {
            for await result in Transaction.updates {
                guard case .verified(let transaction) = result else { continue }
                await transaction.finish()
            }
        }
    }

    @objc(purchaseAnnual:completion:)
    class func purchaseAnnual(_ annual: Bool, completion: @escaping (NSDate?, NSString?) -> Void) {
        startObservingTransactions()
        let productID = annual ? annualProductID : monthlyProductID
        Task { @MainActor in
            do {
                let products = try await Product.products(for: [productID])
                guard let product = products.first else {
                    completion(nil, "product_missing")
                    return
                }
                let result = try await product.purchase()
                switch result {
                case .success(let verification):
                    let transaction = try verified(verification)
                    await transaction.finish()
                    let expiry = transaction.expirationDate ?? fallbackExpiry(annual: annual)
                    completion(expiry as NSDate, nil)
                case .userCancelled:
                    completion(nil, "cancelled")
                case .pending:
                    completion(nil, "pending")
                @unknown default:
                    completion(nil, "purchase_failed")
                }
            } catch {
                completion(nil, "purchase_failed")
            }
        }
    }

    @objc(restorePurchasesWithCompletion:)
    class func restorePurchases(completion: @escaping (NSDate?, NSString?) -> Void) {
        startObservingTransactions()
        Task { @MainActor in
            do {
                try await AppStore.sync()
                var latest: Date?
                for await result in Transaction.currentEntitlements {
                    guard case .verified(let transaction) = result else { continue }
                    guard transaction.productID == monthlyProductID || transaction.productID == annualProductID else { continue }
                    guard let expiry = transaction.expirationDate, expiry > Date() else { continue }
                    if latest == nil || expiry > latest! {
                        latest = expiry
                    }
                }
                if let latest {
                    completion(latest as NSDate, nil)
                } else {
                    completion(nil, "restore_empty")
                }
            } catch {
                if error is CancellationError {
                    completion(nil, "cancelled")
                    return
                }
                if case StoreKitError.userCancelled = error {
                    completion(nil, "cancelled")
                    return
                }
                completion(nil, "restore_failed")
            }
        }
    }

    @objc(currentExpiryWithCompletion:)
    class func currentExpiry(completion: @escaping (NSDate?) -> Void) {
        startObservingTransactions()
        Task {
            var latest: Date?
            for await result in Transaction.currentEntitlements {
                guard case .verified(let transaction) = result else { continue }
                guard transaction.productID == monthlyProductID || transaction.productID == annualProductID else { continue }
                guard let expiry = transaction.expirationDate, expiry > Date() else { continue }
                if latest == nil || expiry > latest! {
                    latest = expiry
                }
            }
            let boxed = latest as NSDate?
            await MainActor.run { completion(boxed) }
        }
    }

    private static func verified<T>(_ result: VerificationResult<T>) throws -> T {
        switch result {
        case .verified(let value):
            return value
        case .unverified:
            throw PremiumStoreError.unverified
        }
    }

    private static func fallbackExpiry(annual: Bool) -> Date {
        Calendar.current.date(byAdding: annual ? .year : .month, value: 1, to: Date()) ?? Date()
    }
}

private enum PremiumStoreError: Error {
    case unverified
}
