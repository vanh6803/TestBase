---
paths:
  - "**/*ViewModel.swift"
---

# ViewModels

- Declare as `@MainActor final class XViewModel: ObservableObject`. Do not use `@Observable` (iOS 17+, the app supports iOS 16).
- Screen state is `enum State: Equatable { case idle, loading, loaded(...), failed(String) }`, declared as `@Published private(set) var state: State = .idle`.
- Inject dependencies through `init` as protocols with defaults: `init(service: PostServiceProtocol = PostService(), router: NavigationRouter = .shared)`.
- Public methods are user actions: `onAppear()`, `didTapX()`, `didSelect(_:)`, `didPullToRefresh()`. Everything else is `private`.
- `onAppear()` only loads when `state == .idle`.
- Catch errors inside the ViewModel and map them to `.failed(error.localizedDescription)`; never throw to the View.
- Do not import SwiftUI unless needed; never hold Views or create other ViewModels.
- Navigate through `NavigationRouter` (`push`, `present`, `setRoot`) passing raw data only.
- Screen scope lives in `Features/<X>/ViewModels/`; global scope in `App/ViewModels/`.
