import Foundation

extension String {
    /// Tra key trong `Localizable.xcstrings` theo ngôn ngữ đang chọn.
    /// Ví dụ: `"home.title".localized`
    var localized: String {
        Bundle.main.localizedString(forKey: self, value: nil, table: nil)
    }

    /// Key có tham số, ví dụ `"error.server".localized(500)` với chuỗi "Server error (%lld)."
    func localized(_ arguments: CVarArg...) -> String {
        String(format: localized, arguments: arguments)
    }
}
