import Foundation

/// API điều hướng public cho toàn app. ViewModel nhận router qua `init`
/// (mặc định `.shared`) để test có thể truyền router riêng.
@MainActor
final class NavigationRouter {
    static let shared = NavigationRouter()

    let coordinator: Coordinator

    init(coordinator: Coordinator = Coordinator()) {
        self.coordinator = coordinator
    }

    /// Đẩy một màn hình vào stack.
    func push(_ route: AppRoute) {
        coordinator.append(route)
    }

    /// Quay lại `count` màn hình.
    func pop(_ count: Int = 1) {
        coordinator.removeLast(count)
    }

    /// Thay màn hình gốc và xoá stack, ví dụ Splash xong thì `setRoot(.home)`.
    func setRoot(_ route: AppRoute) {
        coordinator.replaceRoot(with: route)
    }

    /// Quay về màn hình gốc.
    func popToRoot() {
        coordinator.reset()
    }

    /// Mở màn hình dạng sheet.
    func present(_ route: AppRoute) {
        coordinator.sheet = route
    }

    /// Mở màn hình full screen.
    func presentFullScreen(_ route: AppRoute) {
        coordinator.fullScreen = route
    }

    /// Đóng sheet hoặc full screen đang mở.
    func dismiss() {
        coordinator.clearModals()
    }
}
