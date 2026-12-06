import Foundation

@MainActor
final class SplashViewModel: ObservableObject {
    /// Tiến độ khởi động, 0...1, cho thanh progress.
    @Published private(set) var progress: Double = 0

    private let router: NavigationRouter
    private let minimumDuration: UInt64
    private var hasStarted = false

    init(router: NavigationRouter = .shared, minimumDuration: TimeInterval = 1.5) {
        self.router = router
        self.minimumDuration = UInt64(minimumDuration * 1_000_000_000)
    }

    /// Chạy các bước khởi động rồi chuyển sang màn chính.
    func onAppear(purchase: PurchaseViewModel) async {
        guard !hasStarted else { return }
        hasStarted = true

        let steps: [() async -> Void] = [
            { await purchase.start() },
            // Thêm bước khởi động khác ở đây: remote config, đăng nhập, migrate dữ liệu...
        ]

        let start = DispatchTime.now().uptimeNanoseconds
        for (index, step) in steps.enumerated() {
            await step()
            progress = Double(index + 1) / Double(steps.count + 1)
        }

        // Giữ Splash tối thiểu một khoảng để không bị nháy.
        let elapsed = DispatchTime.now().uptimeNanoseconds - start
        if elapsed < minimumDuration {
            try? await Task.sleep(nanoseconds: minimumDuration - elapsed)
        }

        progress = 1
        router.setRoot(.home)
    }
}
