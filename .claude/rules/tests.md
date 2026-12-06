---
paths:
  - "BaseAppTests/**/*.swift"
---

# Tests

- XCTest. One `XViewModelTests.swift` per ViewModel in `BaseAppTests/Features/`; Core tests in `BaseAppTests/Core/`.
- Test class: `@MainActor final class XViewModelTests: XCTestCase`, subject named `sut`, created in `setUp() async throws`.
- Service mocks in `BaseAppTests/Mocks/MockXService.swift`, configured through properties like `xResult: Result<…, Error>`.
- Test names: `test<Action><ExpectedResult>`, e.g. `testOnAppearShowsErrorWhenServiceFails`.
- Given / When / Then blocks separated by a blank line.
- Assert the whole `state`, not just part of it.
- No real network calls, no `sleep`.
