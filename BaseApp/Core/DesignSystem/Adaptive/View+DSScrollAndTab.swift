import SwiftUI

enum DSScrollEdgeStyle {
    case soft
    case hard
}

extension View {
    // TODO: verify ScrollEdgeEffectStyle case names in Xcode.
    @ViewBuilder
    func dsScrollEdgeEffect(_ style: DSScrollEdgeStyle, for edges: Edge.Set = .top) -> some View {
        if #available(iOS 26.0, *) {
            switch style {
            case .soft: scrollEdgeEffectStyle(.soft, for: edges)
            case .hard: scrollEdgeEffectStyle(.hard, for: edges)
            }
        } else {
            self
        }
    }

    @ViewBuilder
    func dsTabBarMinimizeOnScroll() -> some View {
        if #available(iOS 26.0, *) {
            tabBarMinimizeBehavior(.onScrollDown)
        } else {
            self
        }
    }
}
