import SwiftUI

enum DSButtonProminence {
    case standard
    case prominent
}

extension View {
    // `.glass` is a PrimitiveButtonStyle, so it can't be wrapped in a ButtonStyle.
    @ViewBuilder
    func dsButtonStyle(_ prominence: DSButtonProminence, shape: DSButtonShape = .capsule) -> some View {
        if #available(iOS 26.0, *) {
            switch prominence {
            case .prominent:
                buttonStyle(.glassProminent).dsBorderShape(shape)
            case .standard:
                buttonStyle(.glass).dsBorderShape(shape)
            }
        } else {
            buttonStyle(DSLegacyButtonStyle(prominence: prominence, shape: shape))
        }
    }
}

@available(iOS 26.0, *)
private extension View {
    @ViewBuilder
    func dsBorderShape(_ shape: DSButtonShape) -> some View {
        switch shape {
        case .capsule:
            buttonBorderShape(.capsule)
        case .circle:
            // `.glassProminent` + circle renders artifacts without this clip.
            buttonBorderShape(.circle).clipShape(Circle())
        case .rounded(let radius):
            buttonBorderShape(.roundedRectangle(radius: radius))
        }
    }
}

extension DSButtonShape {
    static var fullWidthDefault: DSButtonShape {
        if #available(iOS 26.0, *) {
            return .capsule
        }
        return .rounded(Radius.md)
    }
}
