import SwiftUI

struct SplashProgressBar: View {
    /// 0...1
    let progress: Double
    var height: CGFloat = 8

    var body: some View {
        GeometryReader { proxy in
            ZStack(alignment: .leading) {
                Capsule()
                    .fill(AppColor.splashProgressTrack)
                Capsule()
                    .fill(AppColor.brandOrange)
                    .frame(width: max(height, proxy.size.width * progress))
            }
        }
        .frame(height: height)
        .animation(.easeInOut(duration: 0.3), value: progress)
    }
}
