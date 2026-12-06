---
paths:
  - "TestBase/Features/**/*.swift"
  - "TestBase/App/**/*.swift"
---

# Screens and feature components

- Screens are named `XScreen` and live in `Features/<X>/Screens/`. Subviews used only in the feature go in `Features/<X>/Components/`. Used by 2+ features → move to `Core/DesignSystem/Components/`.
- A Screen owns its ViewModel: `@StateObject private var viewModel`, created in `init`. Child views receive values and closures, not the whole ViewModel unless they need bindings.
- Order inside a View: properties → `init` → `body` → subviews (`private var` or separate `struct`) → helpers.
- Extract large subviews into their own `struct`; keep `body` under ~40 lines.
- Modifier order: layout (`padding`, `frame`) → background/decoration (`background`, `dsGlass`, `clipShape`) → behavior (`task`, gestures) → accessibility. (Repo convention.)
- Call async work with `.task { await viewModel.onAppear() }`, not `onAppear { Task { … } }`.
- Use `foregroundStyle`, not `foregroundColor`. No `UIScreen.main.bounds`; avoid `GeometryReader` and `AnyView`.
- Every Screen and Component has a `#Preview`.

## Liquid Glass (iOS 26) in Features

- **Never** call `glassEffect`, `.buttonStyle(.glass)`, `.glassProminent`, `GlassEffectContainer`, `ToolbarSpacer`, `Tab(role:)`, `navigationTransition`, `matchedTransitionSource` or `if #available` directly. Use `dsGlass`, `dsButtonStyle`, `DSGlassContainer`, `dsZoomSource`/`dsZoomTransition`, `PrimaryButton`, `SecondaryButton`, `FloatingActionButton`.
- No `.toolbarBackground(...)`, `.presentationBackground(...)` or custom dark backgrounds behind bars.
- No glass in `List`/`ScrollView` rows or as a card background.
- Toolbar: at most ~3 groups, one prominent action on the trailing side, never mix text and icon buttons in one group. Back/Close use standard symbols.
- Sheet: Cancel leading, Done trailing, never Cancel + Done + Back at once.
- List section headers in Title Case (iOS 26 no longer uppercases them).
- At most 1–2 prominent buttons per screen.
- Do not use the `.if(condition)` helper from `View+Extensions` to branch on iOS version.

✗ `Button("Save") { … }.buttonStyle(.glassProminent)`
✓ `PrimaryButton(title: "common.save".localized) { viewModel.didTapSave() }`
