import XCTest
@testable import TestBase

@MainActor
final class SplashViewModelTests: XCTestCase {
    func testOnAppearFinishesProgressThenSetsRootToHome() async {
        let router = NavigationRouter(coordinator: Coordinator())
        let sut = SplashViewModel(router: router, minimumDuration: 0)

        XCTAssertEqual(router.coordinator.root, .splash)

        await sut.onAppear(purchase: PurchaseViewModel(productIDs: []))

        XCTAssertEqual(sut.progress, 1)
        XCTAssertEqual(router.coordinator.root, .home)
    }
}
