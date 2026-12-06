import SwiftUI

struct SecondaryButton: View {
    let title: String
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Text(title)
                .font(AppFont.headline)
                .frame(maxWidth: .infinity)
                .padding(.vertical, Spacing.xs)
        }
        .dsButtonStyle(.standard, shape: .fullWidthDefault)
        .tint(AppColor.primary)
    }
}

#Preview {
    VStack(spacing: Spacing.md) {
        PrimaryButton(title: "Continue") {}
        SecondaryButton(title: "Later") {}
    }
    .padding()
}
