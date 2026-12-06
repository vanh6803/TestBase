---
name: building-adaptive-components
description: Builds and modifies TestBase design-system components that use Liquid Glass on iOS 26+ and Material fallbacks on iOS 16–25. Use when creating or editing anything in Core/DesignSystem, adding a button, toolbar, tab bar, sheet or glass style, or when the user mentions Liquid Glass, iOS 26, glass, adaptive UI or component rules.
---

# Building adaptive components (iOS 26 ↔ iOS 16–25)

The deployment target is iOS 16.0. Components use native iOS 26 APIs when available and a clean fallback on iOS 16–25. Every `#available` lives in `TestBase/Core/DesignSystem/Adaptive/`.

## Existing wrappers

| Wrapper | iOS 26+ | iOS 16–25 |
|---|---|---|
| `dsButtonStyle(.prominent/.standard, shape:)` | `.glassProminent` / `.glass` + `buttonBorderShape` | `DSLegacyButtonStyle` (solid color / material) |
| `DSButtonShape.fullWidthDefault` | `.capsule` | `.rounded(Radius.md)` |
| `dsGlass(_:in:)`, `dsGlass(_:)` | `glassEffect(Glass, in:)` | Material + tint overlay + stroke + shadow |
| `DSGlassStyle` `.regular/.clear/.tinted(_)/.interactive()` | `Glass` | `Material` |
| `DSGlassContainer(spacing:)` | `GlassEffectContainer` | content as-is |
| `dsGlassID(_:in:)` | `glassEffectID` | no-op |
| `dsZoomSource(id:in:)`, `dsZoomTransition(sourceID:in:)` | iOS 18+: `matchedTransitionSource` / `navigationTransition(.zoom)` | no-op |
| `dsScrollEdgeEffect(_:for:)` | `scrollEdgeEffectStyle` | no-op |
| `dsTabBarMinimizeOnScroll()` | `tabBarMinimizeBehavior(.onScrollDown)` | no-op |

Components: `PrimaryButton`, `SecondaryButton`, `FloatingActionButton`, `ErrorView`, `LoadingView`.

## Workflow

1. **Pick the layer**: is it part of the floating control/navigation layer (glass allowed) or the content layer (no glass)? See [liquid-glass-rules.md](references/liquid-glass-rules.md).
2. **Prefer system components**: toolbars, tab bars, sheets, menus, alerts, toggles and sliders get Liquid Glass for free. Only build a component when the system has none.
3. **Tokens first**: add new colors/fonts/spacing to `Tokens/`.
4. **Wrapper**: if a version-specific API is needed, add a `ds*` wrapper in `Adaptive/`. Look up its minimum version and verification status in [availability-apis.md](references/availability-apis.md). Write the fallback following [fallbacks.md](references/fallbacks.md).
5. **Component**: write it in `Components/`, calling wrappers only, no `#available`.
6. **Preview**: `#Preview` with normal/disabled/loading states, light/dark.
7. **Verify**: `./scripts/check-adaptive.sh`; `xcodegen`; build on iOS 26 and iOS 16/17 simulators.

## Wrapper template

```swift
extension View {
    @ViewBuilder
    func dsSomething() -> some View {
        if #available(iOS 26.0, *) {
            newAPI()
        } else {
            self
        }
    }
}
```

For modifiers that take a shape: a `ViewModifier` generic over `<S: Shape>` with `if #available` in `body`. No `AnyView`.

## Don'ts

- Never call glass APIs from `Features/`.
- Never wrap `.glass` in a custom `ButtonStyle` (it is a `PrimitiveButtonStyle`).
- Never use `.if(...)` to branch on iOS version.
- Never add `UIDesignRequiresCompatibility` to `project.yml` (ignored from the iOS 27 SDK on).
- Never use glass libraries that rely on private APIs.
