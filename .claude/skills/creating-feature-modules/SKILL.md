---
name: creating-feature-modules
description: Scaffolds a new feature (screen + ViewModel + components + tests + route) in TestBase following its MVVM feature-first layout. Use when the user asks to add a new screen, feature, flow or module.
---

# Creating a feature

Example feature name: `Profile`. Only create folders that are needed.

## Steps

1. **Propose the structure first** and wait for the repo owner's approval if it adds folders/files beyond the template below.
2. Create the files:
   ```
   TestBase/Features/Profile/
   ├── Screens/ProfileScreen.swift
   ├── ViewModels/ProfileViewModel.swift
   └── Components/            # only if the feature has its own subviews
   TestBaseTests/Features/ProfileViewModelTests.swift
   ```
   New data: `Data/Models/`, `Data/Endpoints/`, `Data/Services/` (protocol + implementation) and `TestBaseTests/Mocks/MockXService.swift`.
3. Add the route: a case in `AppRoute` and in `RouterConfig.view(for:)`, passing raw data only.
4. Strings: add `profile.*` keys to `Resources/Localizable.xcstrings`.
5. Run `xcodegen`, `./scripts/check-adaptive.sh` and the tests.

## Screen template

```swift
import SwiftUI

struct ProfileScreen: View {
    @StateObject private var viewModel: ProfileViewModel

    init(userID: Int) {
        _viewModel = StateObject(wrappedValue: ProfileViewModel(userID: userID))
    }

    var body: some View {
        content
            .navigationTitle("profile.title".localized)
            .task { await viewModel.onAppear() }
    }

    @ViewBuilder
    private var content: some View {
        switch viewModel.state {
        case .idle, .loading:
            LoadingView()
        case .loaded(let user):
            Text(user.name)
        case .failed(let message):
            ErrorView(message: message) { Task { await viewModel.didTapRetry() } }
        }
    }
}

#Preview {
    NavigationStack { ProfileScreen(userID: 1) }
}
```

## ViewModel template

```swift
import Foundation

@MainActor
final class ProfileViewModel: ObservableObject {
    enum State: Equatable {
        case idle
        case loading
        case loaded(User)
        case failed(String)
    }

    @Published private(set) var state: State = .idle

    private let userID: Int
    private let service: UserServiceProtocol
    private let router: NavigationRouter

    init(userID: Int, service: UserServiceProtocol = UserService(), router: NavigationRouter = .shared) {
        self.userID = userID
        self.service = service
        self.router = router
    }

    // MARK: - Actions

    func onAppear() async {
        guard state == .idle else { return }
        await load()
    }

    func didTapRetry() async {
        await load()
    }

    // MARK: - Private

    private func load() async {
        state = .loading
        do {
            state = .loaded(try await service.fetchUser(id: userID))
        } catch {
            state = .failed(error.localizedDescription)
        }
    }
}
```

Write tests following `.claude/rules/tests.md`; see `TestBaseTests/Features/HomeViewModelTests.swift` for an example.
