import XCTest
@testable import TestBase

@MainActor
final class HomeViewModelTests: XCTestCase {
    private var service: MockPostService!
    private var router: NavigationRouter!
    private var sut: HomeViewModel!

    override func setUp() async throws {
        service = MockPostService()
        router = NavigationRouter(coordinator: Coordinator())
        sut = HomeViewModel(service: service, router: router)
    }

    func testOnAppearLoadsPosts() async {
        service.postsResult = .success([.stub(id: 1), .stub(id: 2)])

        await sut.onAppear()

        XCTAssertEqual(sut.state, .loaded([.stub(id: 1), .stub(id: 2)]))
    }

    func testOnAppearShowsErrorWhenServiceFails() async {
        service.postsResult = .failure(NetworkError.noConnection)

        await sut.onAppear()

        XCTAssertEqual(sut.state, .failed(NetworkError.noConnection.localizedDescription))
    }

    func testDidSelectPushesDetail() {
        sut.didSelect(.stub())

        XCTAssertEqual(router.coordinator.path.count, 1)
    }

    func testDidTapSettingsPresentsSheet() {
        sut.didTapSettings()

        XCTAssertEqual(router.coordinator.sheet, .settings)
    }
}
