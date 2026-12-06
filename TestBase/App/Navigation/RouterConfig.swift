import SwiftUI

/// Tên các route trong app.
enum AppRoute: Hashable, Identifiable {
    case splash
    case home
    case postDetail(Post)
    case settings

    var id: Self { self }
}

/// Khai báo route gốc và Screen render cho từng route.
/// Thêm màn mới: thêm 1 `case` vào `AppRoute` và 1 nhánh trong `view(for:)`.
/// Chỉ truyền dữ liệu thô vào Screen, không tạo ViewModel ở đây.
enum RouterConfig {
    /// Route gốc khi mở app.
    static let root: AppRoute = .splash

    @MainActor @ViewBuilder
    static func view(for route: AppRoute) -> some View {
        switch route {
        case .splash:
            SplashScreen()
        case .home:
            HomeScreen()
        case .postDetail(let post):
            PostDetailScreen(post: post)
        case .settings:
            SettingsScreen()
        }
    }
}
