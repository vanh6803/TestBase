import SwiftUI

struct PrimaryButton: View {
    let title: String
    var isLoading = false
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            ZStack {
                Text(title)
                    .font(AppFont.headline)
                    .opacity(isLoading ? 0 : 1)
                if isLoading {
                    ProgressView().tint(.white)
                }
            }
            .frame(maxWidth: .infinity)
            .padding(.vertical, Spacing.xs)
        }
        .dsButtonStyle(.prominent, shape: .fullWidthDefault)
        .tint(AppColor.primary)
        .disabled(isLoading)
    }
}

#Preview {
    VStack(spacing: Spacing.md) {
        PrimaryButton(title: "Continue") {}
        PrimaryButton(title: "Loading", isLoading: true) {}
    }
    .padding()
}
