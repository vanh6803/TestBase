import SwiftUI

/// Chỉ giữ trạng thái điều hướng. Không gọi trực tiếp từ View/ViewModel,
/// hãy dùng `NavigationRouter`.
@MainActor
final class Coordinator: ObservableObject {
    /// Màn hình gốc của NavigationStack (splash, home, onboarding...).
    @Published var root: AppRoute = RouterConfig.root
    @Published var path = NavigationPath()
    @Published var sheet: AppRoute?
    @Published var fullScreen: AppRoute?

    func append(_ route: AppRoute) {
        path.append(route)
    }

    func removeLast(_ count: Int = 1) {
        guard !path.isEmpty else { return }
        path.removeLast(min(count, path.count))
    }

    func reset() {
        path = NavigationPath()
    }

    func replaceRoot(with route: AppRoute) {
        clearModals()
        path = NavigationPath()
        root = route
    }

    func clearModals() {
        sheet = nil
        fullScreen = nil
    }
}
