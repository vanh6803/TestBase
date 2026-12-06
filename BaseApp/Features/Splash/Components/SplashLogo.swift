import SwiftUI

struct SplashLogo: View {
    var size: CGFloat = 110

    var body: some View {
        // Thay bằng Image("AppLogo") khi có asset logo.
        RoundedRectangle(cornerRadius: size * 0.24, style: .continuous)
            .fill(Color.white.opacity(0.92))
            .frame(width: size, height: size)
            .shadow(color: AppColor.splashGlow.opacity(0.8), radius: 16)
            .shadow(color: AppColor.splashGlow.opacity(0.35), radius: 40)
    }
}
