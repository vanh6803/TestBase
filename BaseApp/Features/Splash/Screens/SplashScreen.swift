import SwiftUI

/// Route `.splash`, là `RouterConfig.root`. Chạy các bước khởi động
/// (ví dụ load giao dịch) rồi `setRoot(.home)`.
struct SplashScreen: View {
    @StateObject private var viewModel = SplashViewModel()

    @EnvironmentObject private var purchase: PurchaseViewModel

    var body: some View {
        ZStack {
            AppColor.splashBackground.ignoresSafeArea()

            VStack(spacing: Spacing.lg) {
                SplashLogo()
                SplashTitle()
            }

            VStack {
                Spacer()
                SplashProgressBar(progress: viewModel.progress)
                    .frame(width: 200)
                    .padding(.bottom, 60)
            }
        }
        .toolbar(.hidden, for: .navigationBar)
        .preferredColorScheme(.dark)
        .task { await viewModel.onAppear(purchase: purchase) }
    }
}

#Preview {
    SplashScreen()
        .environmentObject(PurchaseViewModel(productIDs: []))
}
