import SwiftUI

/// View gốc của app: gắn Coordinator vào NavigationStack, mọi màn hình
/// (kể cả Splash) được render qua `RouterConfig` theo route.
@MainActor
struct RootView: View {
    @ObservedObject private var coordinator = NavigationRouter.shared.coordinator
    @ObservedObject private var language = LanguageManager.shared

    // Global ViewModel: RootView giữ instance để chúng sống suốt app,
    // còn việc khởi chạy (load dữ liệu) do route `.splash` thực hiện.
    @StateObject private var appState = AppStateViewModel()
    @StateObject private var purchase = PurchaseViewModel()

    var body: some View {
        NavigationStack(path: $coordinator.path) {
            RouterConfig.view(for: coordinator.root)
                .id(coordinator.root)
                .transition(.opacity)
                .navigationDestination(for: AppRoute.self) { route in
                    RouterConfig.view(for: route)
                        .withAppEnvironment(appState, purchase, language)
                }
        }
        // Đổi ngôn ngữ thì dựng lại stack để mọi chuỗi được tra lại.
        // `path` nằm trong Coordinator nên vị trí điều hướng được giữ nguyên.
        .id(language.current)
        .animation(.easeInOut(duration: 0.35), value: coordinator.root)
        .withAppEnvironment(appState, purchase, language)
        .sheet(item: $coordinator.sheet) { route in
            NavigationStack { RouterConfig.view(for: route) }
                .withAppEnvironment(appState, purchase, language)
        }
        .fullScreenCover(item: $coordinator.fullScreen) { route in
            NavigationStack { RouterConfig.view(for: route) }
                .withAppEnvironment(appState, purchase, language)
        }
    }
}

private extension View {
    func withAppEnvironment(
        _ appState: AppStateViewModel,
        _ purchase: PurchaseViewModel,
        _ language: LanguageManager
    ) -> some View {
        environmentObject(appState)
            .environmentObject(purchase)
            .environmentObject(language)
            .environment(\.locale, language.current.locale)
            .environment(\.layoutDirection, language.layoutDirection)
    }
}
