---
paths:
  - "TestBase/Core/DesignSystem/**/*.swift"
---

# Design system

Three folders:
- `Tokens/`: `AppColor`, `AppFont`, `Spacing`, `Radius`, `DSButtonShape`. No Views.
- `Adaptive/`: **the only place** allowed to use `#available`/`@available` for version-specific UI APIs. Modifiers are named `ds*`, types `DS*`.
- `Components/`: shared components. They call `Adaptive/` wrappers only and never use `#available` themselves.

Rules for `Adaptive/`:
- Gate on the real minimum version of the API: glass / `tabBarMinimizeBehavior` / `scrollEdgeEffectStyle` → iOS 26; `navigationTransition(.zoom)` / `matchedTransitionSource` / `Tab` → iOS 18; iOS 27 APIs (`TabRole.prominent`, `ToolbarOverflowMenu`…) → iOS 27.
- Branch with `if #available` inside a `@ViewBuilder` or `ViewModifier.body`. No `AnyView`, no `any Shape` parameters; use generics `<S: Shape>`.
- `.glass`/`.glassProminent` are `PrimitiveButtonStyle`s: branch at the View level (`dsButtonStyle`), never wrap them in a `ButtonStyle`.
- Keep iOS 16–25 fallbacks modest: Material + thin stroke + soft shadow. Do not emulate refraction, morphing, scroll edge effects or tab bar minimizing. Effects with no fallback return `self`.
- No libraries that use private APIs (e.g. LiquidGlassKit).
- Apply `glassEffect` after layout modifiers. Wrap adjacent glass views in `DSGlassContainer`. `.interactive()` only on tappable views. `.glassProminent` + circle needs `.clipShape(Circle())`.
- Tint glass only for the primary action. The `.clear` variant only over photos/video.

Rules for `Components/`:
- Primary/secondary buttons use `dsButtonStyle(.prominent/.standard)` + `.tint(AppColor.primary)`. Buttons have pressed and disabled states.
- Every component has a `#Preview`. Check on iOS 26 and iOS 16/17 simulators, light/dark, large Dynamic Type.
- New asset colors need dark and increased-contrast variants.
- Fonts use text styles (Dynamic Type), never fixed sizes.
- Never hard-code control heights; let `controlSize` decide.

After editing, run `./scripts/check-adaptive.sh`.
