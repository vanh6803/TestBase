import Foundation

@MainActor
final class SettingsViewModel: ObservableObject {
    let appVersion: String

    private let router: NavigationRouter
    private let languageManager: LanguageManager

    init(
        router: NavigationRouter = .shared,
        languageManager: LanguageManager = .shared,
        bundle: Bundle = .main
    ) {
        self.router = router
        self.languageManager = languageManager
        self.appVersion = bundle.object(forInfoDictionaryKey: "CFBundleShortVersionString") as? String ?? "-"
    }

    func didSelectLanguage(_ language: Language) {
        languageManager.setLanguage(language)
    }

    func didTapClose() {
        router.dismiss()
    }
}
