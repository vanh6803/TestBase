import SwiftUI

struct SettingsScreen: View {
    @StateObject private var viewModel = SettingsViewModel()

    // Global-scope: đọc từ environment.
    @EnvironmentObject private var purchase: PurchaseViewModel
    @EnvironmentObject private var language: LanguageManager

    var body: some View {
        List {
            Section {
                Picker("settings.language".localized, selection: languageBinding) {
                    ForEach(Language.allCases) { item in
                        Text(item.displayName).tag(item)
                    }
                }
            }

            Section {
                HStack {
                    Text("settings.premium".localized)
                    Spacer()
                    Text(purchase.isPremium ? "settings.premium.active".localized : "settings.premium.inactive".localized)
                        .foregroundStyle(AppColor.textSecondary)
                }
                Button("settings.restore".localized) {
                    Task { await purchase.restore() }
                }
                .disabled(purchase.isProcessing)
            }

            Section {
                HStack {
                    Text("settings.version".localized)
                    Spacer()
                    Text(viewModel.appVersion).foregroundStyle(AppColor.textSecondary)
                }
            }
        }
        .navigationTitle("settings.title".localized)
        .toolbar {
            Button("common.close".localized) { viewModel.didTapClose() }
        }
    }

    private var languageBinding: Binding<Language> {
        Binding(
            get: { language.current },
            set: { viewModel.didSelectLanguage($0) }
        )
    }
}
