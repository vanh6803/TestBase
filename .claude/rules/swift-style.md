---
paths:
  - "**/*.swift"
---

# Swift style

- Follow the Swift API Design Guidelines: types `UpperCamelCase`, everything else `lowerCamelCase`. Booleans read as assertions: `isLoading`, `hasError`, `canRetry`.
- Mutating methods are verbs (`sort()`), non-mutating ones are nouns or past participles (`sorted()`). Factory methods start with `make`.
- UI actions are named `didTapX`, `didSelect(_:)`, `onAppear()`.
- Use the tightest access control. Prefer `private` over `fileprivate`. Classes are `final` by default.
- One primary type per file, file name = type name. Extensions go in `Type+Feature.swift` (e.g. `View+DSGlass.swift`).
- Group code with `// MARK: - Actions`, `// MARK: - Private`.
- Prefer `let`, early-exit `guard`, and `if let x {` shorthand.
- No `try!`, no force unwrap `!`, no `as!` outside tests.
- Use async/await instead of completion handlers. No `DispatchQueue.main.async` in new code; use `@MainActor`.
- No commented-out code and no `print`. Log through `AppLogger`.
- Comments: only for a non-obvious "why", a workaround or a known platform bug. Do not restate what the code says. Doc comments (`///`) only where a Core API's behavior is not obvious from its name.

✗ `func loadData(completion: @escaping (Result<[Post], Error>) -> Void)`
✓ `func fetchPosts() async throws -> [Post]`
