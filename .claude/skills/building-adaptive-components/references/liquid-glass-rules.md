# Liquid Glass component rules (iOS 26 HIG)

Sources: Apple HIG, "Adopting Liquid Glass", WWDC25 sessions 219/323/356.

## General principles

- Glass is a functional layer for controls and navigation floating above content. **Never use glass in the content layer** (exception: slider/toggle knobs while dragged, done by the system).
- Use glass sparingly. Never stack glass on glass; wrap adjacent glass in a container.
- Two variants: `regular` (almost everything) and `clear` (only over photos/video, add a ~35% dark dimming layer on bright content). Never mix them.
- Tint only the primary action. To emphasize, tint the background, not the text.
- Users can switch Liquid Glass to Tinted (iOS 26.1), Reduce Transparency or Increase Contrast. Never rely on seeing content through bars.

## Per component

| Component | Automatic with the iOS 26 SDK | Rules |
|---|---|---|
| Toolbar / nav bar | Items float on glass, auto-grouped, monochrome icons | ≤ ~3 groups; never mix text and icon buttons in a group; one prominent action, trailing; title < 15 chars, not the app name; standard Back/Close symbols; hide items with `.hidden()` on ToolbarContent |
| Tab bar | Floating, glass background | Tabs navigate, never perform actions; never hide/disable tabs; avoid a More tab; one-word labels; filled symbols; badges only for important info; minimize-on-scroll is opt-in; bottom accessory only for persistent features (e.g. a player) |
| Search | `.searchable` sits at the bottom on iPhone | Bottom when there is room; `Tab(role: .search)` for app-wide search |
| Sheet | Larger corners; half sheets inset, full height opaque | Remove `presentationBackground`; one sheet at a time; Cancel leading, Done trailing; never Cancel + Done + Back; resizable sheets show a grabber; zoom from the source button |
| Alert / action sheet | Action sheets spring from their source | Attach `confirmationDialog` to the triggering control; title ≤ 2 lines; 1–2 word buttons; avoid "OK" except for informational alerts |
| Menu | Glass, leading icons | Within a group: all items have icons or none do |
| Button | Bordered defaults to capsule; extra-large size exists | 1–2 prominent buttons per view; distinguish by style, not size; never make a destructive action primary; custom buttons need a pressed state |
| Toggle/slider/segmented/text field | Rounder, glass knob while dragging; sliders with `step` show ticks | Never hard-code sizes |
| List / Form | Taller rows, rounder sections; headers no longer uppercased | Title Case headers; grouped form style; never glass rows |
| Scroll edge effect | Applied by system bars | Keep automatic; at most one per view; not decorative; replaces dark backgrounds behind bars |
| App icon | System adds reflections | Unmasked square layers, Icon Composer 1024×1024, default/dark/clear/tinted variants |

## Shapes

- Three kinds: **fixed** (constant radius), **capsule** (half the height), **concentric** (parent radius − padding).
- iPhone: controls near the screen edge use capsules with extra margin.
- Components used both nested and standalone: concentric with a fallback radius (concentric API unverified, use `Radius` for now).

## Accessibility

- Reduce Transparency → frostier glass; Increase Contrast → black/white with a border; Reduce Motion → no elastic effects. Automatic for system components.
- Custom colors need light, dark and increased-contrast variants. Fonts use Dynamic Type.
