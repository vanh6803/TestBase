import SwiftUI

extension View {
    func dsGlass<S: Shape>(_ style: DSGlassStyle = .regular, in shape: S) -> some View {
        modifier(DSGlassModifier(style: style, shape: shape))
    }

    func dsGlass(_ style: DSGlassStyle = .regular) -> some View {
        dsGlass(style, in: Capsule())
    }
}

private struct DSGlassModifier<S: Shape>: ViewModifier {
    let style: DSGlassStyle
    let shape: S

    func body(content: Content) -> some View {
        if #available(iOS 26.0, *) {
            content.glassEffect(style.glass, in: shape)
        } else {
            content
                .background {
                    ZStack {
                        shape.fill(style.fallbackMaterial)
                        if let tint = style.tint {
                            shape.fill(tint.opacity(0.3))
                        }
                    }
                    .shadow(color: .black.opacity(0.12), radius: 8, y: 4)
                }
                .overlay {
                    shape.stroke(Color.white.opacity(0.25), lineWidth: 0.5)
                }
        }
    }
}
