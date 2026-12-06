# Version-gated APIs

Status: ✓ = used in the repo / confirmed by Apple docs; ⚠︎ = **not verified in Xcode**, check Quick Help before use.
The repo has never been built in Xcode; update this table after the first build.

## iOS 18 (gate `#available(iOS 18.0, *)`)

| API | Status | Wrapper |
|---|---|---|
| `matchedTransitionSource(id:in:)` | ✓ | `dsZoomSource` |
| `navigationTransition(.zoom(sourceID:in:))` | ✓ | `dsZoomTransition` |
| `Tab(_:systemImage:value:)`, `TabView(selection:)` with `Tab` | ✓ | none yet (no TabView in the app) |

## iOS 26 (gate `#available(iOS 26.0, *)`)

| API | Status | Wrapper |
|---|---|---|
| `glassEffect(_ glass: Glass = .regular, in shape: some Shape = .capsule)` | ✓ | `dsGlass` |
| `Glass.regular`, `.clear`, `.identity`, `.tint(_:)`, `.interactive()` | ✓ (community) | `DSGlassStyle` |
| `GlassEffectContainer(spacing:content:)` | ✓ (community) | `DSGlassContainer` |
| `glassEffectID(_:in:)` | ✓ (community) | `dsGlassID` |
| `glassEffectUnion(id:namespace:)` | ⚠︎ labels differ between sources | none |
| `glassEffectTransition(_:)` | ⚠︎ | none |
| `.buttonStyle(.glass)`, `.buttonStyle(.glassProminent)` (PrimitiveButtonStyle) | ✓ | `dsButtonStyle` |
| `buttonBorderShape(.circle)` | ✓ (iOS 17+) | only in the iOS 26 branch |
| `controlSize(.extraLarge)` | ⚠︎ symbol name | none |
| `ToolbarSpacer(.fixed/.flexible, placement:)` | ⚠︎ init labels; unclear if `ToolbarContentBuilder` supports `if #available` | none |
| `sharedBackgroundVisibility(.hidden)` on ToolbarItem | ⚠︎ | none |
| `scrollEdgeEffectStyle(.soft/.hard, for:)` | ⚠︎ case names | `dsScrollEdgeEffect` |
| `backgroundExtensionEffect()` | ✓ (Apple updates page) | none |
| `tabBarMinimizeBehavior(.onScrollDown)` | ✓ | `dsTabBarMinimizeOnScroll` |
| `tabViewBottomAccessory { }` | ✓; `isEnabled:` variant (26.1) ⚠︎ | none — fallback `safeAreaInset(edge: .bottom)` |
| `Tab(role: .search)` | ✓ | none — gate iOS 26 |
| `searchToolbarBehavior(.minimize)` | ⚠︎ `.minimize` vs `.minimized` | none |
| `ConcentricRectangle`, `.rect(corners: .concentric)` | ⚠︎ API changed during beta | none — use `Radius` |
| `Slider(value:in:step:)` ticks; `ticks:` builder | ⚠︎ | none |

## iOS 27 (gate `#available(iOS 27.0, *)`)

`TabRole.prominent`, `ToolbarOverflowMenu`, `visibilityPriority`, `toolbarMinimizationBehavior`, `NavigationTransition.crossFade` — ⚠︎ all unverified.

## Known pitfalls

- `.glassProminent` + `.circle` renders artifacts → add `.clipShape(Circle())` (done in `dsButtonStyle`).
- `.interactive()` on a `RoundedRectangle` may render as a capsule.
- To disable glass conditionally use `Glass.identity` instead of removing the modifier.
- iOS 26.3/26.4: toolbar glass follows light/dark mode instead of the content behind it; custom glass does not match.
- A "missing weak symbol" crash for `glassEffect` was reported in debug builds (macOS) even inside `#available`. If it happens, isolate the code in an `@available(iOS 26, *)` type.
- Glass cannot sample other glass → always use a container.
- `UIDesignRequiresCompatibility` is ignored when linking against the iOS 27 SDK.
