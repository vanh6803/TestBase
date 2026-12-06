import SwiftUI

struct FloatingActionButton: View {
    let systemImage: String
    let accessibilityLabel: String
    var prominence: DSButtonProminence = .prominent
    let action: () -> Void

    var body: some View {
        Button(action: action) {
            Image(systemName: systemImage)
                .font(.title2.weight(.semibold))
                .frame(width: 32, height: 32)
        }
        .dsButtonStyle(prominence, shape: .circle)
        .tint(AppColor.primary)
        .accessibilityLabel(accessibilityLabel)
    }
}

#Preview {
    ZStack(alignment: .bottomTrailing) {
        List(0..<30, id: \.self) { Text("Row \($0)") }
        FloatingActionButton(systemImage: "plus", accessibilityLabel: "Add") {}
            .padding(Spacing.lg)
    }
}
