import Foundation

/// Global-scope: trạng thái chung của app (ví dụ: đã đăng nhập, đã onboarding...).
/// Hiện để trống, thêm state khi app cần. Instance do `RootView` giữ,
/// dùng ở mọi màn hình qua `@EnvironmentObject`.
@MainActor
final class AppStateViewModel: ObservableObject {}
