---
name: reviewing-swiftui-code
description: Reviews Swift/SwiftUI changes in TestBase against its iOS 16 target, MVVM rules, Liquid Glass boundaries and code conventions. Use when asked to review code, a diff or a pull request, or before opening a PR.
---

# Reviewing SwiftUI code

Run first: `./scripts/check-adaptive.sh` and `git diff --stat`. Then go through each section; report every issue with `file:line` and a fix.

## 1. Compiles for iOS 16
- [ ] No iOS 17+ APIs outside `Core/DesignSystem/Adaptive/` (`@Observable`, `@Bindable`, `onChange(of:) { old, new in }`, `Tab`, `ScrollPosition`, `.containerRelativeFrame`, `buttonBorderShape(.circle)`…).
- [ ] Every `#available` gates the real minimum version (18 for zoom/Tab, 26 for glass, 27 for newer APIs).

## 2. Liquid Glass boundaries
- [ ] Features never call glass APIs directly, only `ds*` wrappers and components.
- [ ] No glass in rows/cards/backgrounds; no glass on glass; adjacent glass wrapped in `DSGlassContainer`.
- [ ] No `toolbarBackground`, `presentationBackground`.
- [ ] ≤ 2 prominent buttons per screen; one prominent toolbar action, trailing.
- [ ] Section headers in Title Case.

## 3. Architecture
- [ ] Correct folders `Features/<X>/{Screens,ViewModels,Components}`; global ViewModels in `App/ViewModels/`.
- [ ] Screens create their ViewModel with `@StateObject` in `init`; the router never creates ViewModels.
- [ ] Features don't import/call other features; `Data/` doesn't import SwiftUI; `Core/` doesn't use `Data/`/`Features/`.

## 4. ViewModels & async
- [ ] `@MainActor final class … ObservableObject`, `@Published private(set) var state`.
- [ ] Errors mapped to `.failed`; no `try!` or force unwraps.
- [ ] `.task {}` instead of `onAppear { Task {} }`.

## 5. UI & accessibility
- [ ] Colors/fonts/spacing from tokens; strings `.localized` and present in `Localizable.xcstrings`.
- [ ] Icon buttons have `accessibilityLabel`; `Button` instead of `onTapGesture`.
- [ ] Dynamic Type: no fixed font sizes or control heights.
- [ ] `#Preview` present.

## 6. Tests & style
- [ ] New/changed ViewModels have tests; mocks in `TestBaseTests/Mocks/`.
- [ ] Follows `.claude/rules/swift-style.md` (naming, access control, MARK, comments only where necessary).

Conclude with must-fix issues first, then suggestions.
