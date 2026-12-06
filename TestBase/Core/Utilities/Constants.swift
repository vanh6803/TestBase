import Foundation

enum Constants {
    enum Keychain {
        static let accessToken = "access_token"
        static let refreshToken = "refresh_token"
    }

    enum UserDefaultsKey {
        static let hasOnboarded = "has_onboarded"
        static let appLanguage = "app_language"
    }

    enum Purchase {
        /// Product ID khai báo trên App Store Connect (hoặc file .storekit khi test).
        static let productIDs: [String] = [
            // "com.dev.testbase.premium.monthly",
            // "com.dev.testbase.premium.yearly",
        ]
    }
}
