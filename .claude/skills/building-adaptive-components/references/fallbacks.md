# Fallbacks for iOS 16–25

Goal: look clean next to old-style system bars. **Do not** emulate Liquid Glass.

| iOS 26 effect | Fallback |
|---|---|
| Glass regular / clear | `.ultraThinMaterial` (or `.thinMaterial`) on the shape + white 0.5pt stroke at 0.25 opacity + shadow `black 12%, radius 8, y 4` |
| Glass tinted | `.regularMaterial` + tint color at 0.3 opacity |
| `.glassProminent` | `AppColor.primary` fill, white label (keeps the old look for iOS 16–25 users) |
| `.glass` (secondary button) | `.thinMaterial` + `primary 10%` stroke, `AppColor.primary` label |
| Interactive (elastic on touch) | `scaleEffect(0.97)` while pressed, 0.15s animation |
| `GlassEffectContainer` | content as-is |
| `glassEffectID` / morph / union | no-op |
| Zoom transition (iOS 18) | default transition |
| Scroll edge effect | no-op (old system bars already have a background) |
| Tab bar minimize, search tab | no-op / plain `.tabItem` |
| `tabViewBottomAccessory` | `safeAreaInset(edge: .bottom)` |
| `backgroundExtensionEffect` | no-op |
| Concentric corners | `RoundedRectangle(cornerRadius: Radius.x, style: .continuous)` |

Never emulate refraction, morph/merge, scroll edge effects or tab bar minimizing. Never use libraries built on private APIs (`CABackdropLayer`, `_UILiquidLensView`).
