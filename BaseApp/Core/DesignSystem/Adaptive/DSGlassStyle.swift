import SwiftUI

struct DSGlassStyle {
    enum Variant {
        case regular
        case clear
    }

    var variant: Variant = .regular
    var tint: Color?
    var isInteractive = false

    static let regular = DSGlassStyle()
    static let clear = DSGlassStyle(variant: .clear)

    static func tinted(_ color: Color) -> DSGlassStyle {
        DSGlassStyle(tint: color)
    }

    func interactive() -> DSGlassStyle {
        var copy = self
        copy.isInteractive = true
        return copy
    }

    @available(iOS 26.0, *)
    var glass: Glass {
        var glass: Glass = variant == .clear ? .clear : .regular
        if let tint {
            glass = glass.tint(tint)
        }
        if isInteractive {
            glass = glass.interactive()
        }
        return glass
    }

    var fallbackMaterial: Material {
        switch variant {
        case .regular: return tint == nil ? .ultraThinMaterial : .regularMaterial
        case .clear: return .ultraThinMaterial
        }
    }
}
