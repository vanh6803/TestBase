import Foundation

extension Date {
    /// Định dạng ngày, ví dụ `toString("dd/MM/yyyy")`.
    func toString(_ format: String = "dd/MM/yyyy", locale: Locale = Locale(identifier: "vi_VN")) -> String {
        let formatter = DateFormatter()
        formatter.locale = locale
        formatter.dateFormat = format
        return formatter.string(from: self)
    }
}
