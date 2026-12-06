import Foundation

/// Các ngôn ngữ app hỗ trợ. `rawValue` là mã ngôn ngữ (dạng `ar_TN`, `pt_BR`).
enum Language: String, CaseIterable, Identifiable, Codable {
    case en
    case fr
    case hi
    case arTN = "ar_TN"
    case arOM = "ar_OM"
    case bn
    case ptBR = "pt_BR"
    case id
    case ptPT = "pt_PT"
    case es
    case mr
    case te
    case ta
    case vi
    case de
    case ko
    case deAT = "de_AT"
    case ja
    case tr
    case it
    case nl
    case da
    case ga
    case pl
    case zu

    /// Ngôn ngữ dùng khi không tìm được ngôn ngữ phù hợp.
    static let fallback: Language = .en

    var id: String { rawValue }

    /// Tên thư mục `.lproj` (dùng dấu gạch ngang: `pt-BR`).
    var lprojCode: String { rawValue.replacingOccurrences(of: "_", with: "-") }

    /// Mã ngôn ngữ không kèm vùng: `ar_TN` -> `ar`.
    var languageCode: String { String(rawValue.prefix { $0 != "_" }) }

    var locale: Locale { Locale(identifier: rawValue) }

    /// Ngôn ngữ viết từ phải sang trái.
    var isRTL: Bool { ["ar", "he", "fa", "ur"].contains(languageCode) }

    /// Tên ngôn ngữ viết bằng chính ngôn ngữ đó, dùng cho màn chọn ngôn ngữ.
    var displayName: String {
        switch self {
        case .en: return "English"
        case .fr: return "Français"
        case .hi: return "हिन्दी"
        case .arTN: return "العربية (تونس)"
        case .arOM: return "العربية (عُمان)"
        case .bn: return "বাংলা"
        case .ptBR: return "Português (Brasil)"
        case .id: return "Bahasa Indonesia"
        case .ptPT: return "Português (Portugal)"
        case .es: return "Español"
        case .mr: return "मराठी"
        case .te: return "తెలుగు"
        case .ta: return "தமிழ்"
        case .vi: return "Tiếng Việt"
        case .de: return "Deutsch"
        case .ko: return "한국어"
        case .deAT: return "Deutsch (Österreich)"
        case .ja: return "日本語"
        case .tr: return "Türkçe"
        case .it: return "Italiano"
        case .nl: return "Nederlands"
        case .da: return "Dansk"
        case .ga: return "Gaeilge"
        case .pl: return "Polski"
        case .zu: return "isiZulu"
        }
    }

    /// Tên ngôn ngữ theo ngôn ngữ đang hiển thị, ví dụ đang dùng tiếng Việt thì `fr` là "Tiếng Pháp".
    func localizedName(in display: Language) -> String {
        display.locale.localizedString(forIdentifier: rawValue) ?? displayName
    }

    /// Chọn ngôn ngữ phù hợp nhất với danh sách ngôn ngữ của máy
    /// (`Locale.preferredLanguages`, dạng `vi-VN`, `pt-BR`, `ar-EG`).
    /// Ưu tiên khớp đủ ngôn ngữ + vùng, sau đó khớp theo ngôn ngữ.
    static func preferred(from identifiers: [String] = Locale.preferredLanguages) -> Language {
        for identifier in identifiers {
            let normalized = identifier.replacingOccurrences(of: "-", with: "_")
            let parts = normalized.split(separator: "_").map(String.init)
            guard let language = parts.first else { continue }

            // Khớp ngôn ngữ + vùng (bỏ qua phần script như `zh_Hans`).
            if let region = parts.last(where: { $0.count == 2 && $0 == $0.uppercased() }),
               let exact = Language(rawValue: "\(language)_\(region)") {
                return exact
            }
            if let plain = Language(rawValue: language) {
                return plain
            }
            if let sameLanguage = allCases.first(where: { $0.languageCode == language }) {
                return sameLanguage
            }
        }
        return fallback
    }
}
