import SwiftUI

/// Quản lý ngôn ngữ của app, đổi được ngay trong app không cần khởi động lại.
///
/// - Lần đầu mở app: theo ngôn ngữ của máy (`Language.preferred()`).
/// - Sau khi người dùng chọn: lưu vào UserDefaults và dùng lại ở lần mở sau.
/// - `RootView` quan sát `current` để cập nhật `locale`, `layoutDirection` và vẽ lại UI.
@MainActor
final class LanguageManager: ObservableObject {
    static let shared = LanguageManager()

    @Published private(set) var current: Language

    private let storage: UserDefaultsStorage

    init(storage: UserDefaultsStorage = .shared) {
        self.storage = storage
        let saved = storage.get(String.self, forKey: Constants.UserDefaultsKey.appLanguage)
            .flatMap(Language.init(rawValue:))
        self.current = saved ?? Language.preferred()
        apply(current)
    }

    var layoutDirection: LayoutDirection { current.isRTL ? .rightToLeft : .leftToRight }

    /// Người dùng đã tự chọn ngôn ngữ trong app hay chưa.
    var hasUserSelection: Bool {
        storage.get(String.self, forKey: Constants.UserDefaultsKey.appLanguage) != nil
    }

    func setLanguage(_ language: Language) {
        guard language != current else { return }
        storage.set(language.rawValue, forKey: Constants.UserDefaultsKey.appLanguage)
        apply(language)
        current = language
    }

    /// Xoá lựa chọn, quay về theo ngôn ngữ của máy.
    func resetToSystem() {
        storage.remove(forKey: Constants.UserDefaultsKey.appLanguage)
        let language = Language.preferred()
        apply(language)
        current = language
    }

    private func apply(_ language: Language) {
        Bundle.setLanguage(language)
    }
}
