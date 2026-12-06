import SwiftUI

struct SplashTitle: View {
    var highlight = "HD"
    var title = "Camera"
    var fontSize: CGFloat = 44

    var body: some View {
        HStack(spacing: fontSize * 0.18) {
            Text(highlight)
                .foregroundStyle(
                    LinearGradient(
                        colors: [AppColor.brandOrangeLight, AppColor.brandOrange],
                        startPoint: .top,
                        endPoint: .bottom
                    )
                )
            Text(title)
                .foregroundStyle(.white)
        }
        .font(.system(size: fontSize, weight: .bold, design: .serif))
    }
}
