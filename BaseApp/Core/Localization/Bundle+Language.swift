import Foundation
import ObjectiveC

private var languageBundleKey: UInt8 = 0

/// Bundle thay thế cho `Bundle.main` để tra chuỗi theo ngôn ngữ đang chọn trong app.
private final class LanguageOverrideBundle: Bundle {
    override func localizedString(forKey key: String, value: String?, table tableName: String?) -> String {
        guard let bundle = objc_getAssociatedObject(self, &languageBundleKey) as? Bundle else {
            return super.localizedString(forKey: key, value: value, table: tableName)
        }
        return bundle.localizedString(forKey: key, value: value, table: tableName)
    }
}

extension Bundle {
    /// Bundle `.lproj` của một ngôn ngữ. Thử `pt-BR` trước, không có thì thử `pt`.
    static func bundle(for language: Language) -> Bundle? {
        for code in [language.lprojCode, language.languageCode] {
            if let path = Bundle.main.path(forResource: code, ofType: "lproj"),
               let bundle = Bundle(path: path) {
                return bundle
            }
        }
        return nil
    }

    /// Đổi ngôn ngữ dùng cho `Bundle.main.localizedString` (và `String.localized`).
    static func setLanguage(_ language: Language) {
        if !(Bundle.main is LanguageOverrideBundle) {
            object_setClass(Bundle.main, LanguageOverrideBundle.self)
        }
        objc_setAssociatedObject(
            Bundle.main,
            &languageBundleKey,
            bundle(for: language),
            .OBJC_ASSOCIATION_RETAIN_NONATOMIC
        )
    }
}
