import SwiftUI

struct DSLegacyButtonStyle: ButtonStyle {
    let prominence: DSButtonProminence
    let shape: DSButtonShape

    @Environment(\.isEnabled) private var isEnabled

    func makeBody(configuration: Configuration) -> some View {
        configuration.label
            .padding(.horizontal, isCircle ? Spacing.sm + Spacing.xs : Spacing.md)
            .padding(.vertical, Spacing.sm + Spacing.xs)
            .foregroundStyle(prominence == .prominent ? Color.white : AppColor.primary)
            .background { background }
            .contentShape(Rectangle())
            .opacity(isEnabled ? 1 : 0.5)
            .scaleEffect(configuration.isPressed ? 0.97 : 1)
            .animation(.easeOut(duration: 0.15), value: configuration.isPressed)
    }

    private var isCircle: Bool {
        if case .circle = shape { return true }
        return false
    }

    @ViewBuilder
    private var background: some View {
        switch shape {
        case .capsule: fill(Capsule())
        case .circle: fill(Circle())
        case .rounded(let radius): fill(RoundedRectangle(cornerRadius: radius, style: .continuous))
        }
    }

    @ViewBuilder
    private func fill<S: Shape>(_ shape: S) -> some View {
        switch prominence {
        case .prominent:
            shape.fill(AppColor.primary)
        case .standard:
            shape.fill(.thinMaterial)
                .overlay { shape.stroke(Color.primary.opacity(0.1), lineWidth: 0.5) }
        }
    }
}
