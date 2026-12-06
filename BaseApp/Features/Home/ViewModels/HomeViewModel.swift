import Foundation

@MainActor
final class HomeViewModel: ObservableObject {
    enum State: Equatable {
        case idle
        case loading
        case loaded([Post])
        case failed(String)
    }

    @Published private(set) var state: State = .idle

    private let service: PostServiceProtocol
    private let router: NavigationRouter

    init(service: PostServiceProtocol = PostService(), router: NavigationRouter = .shared) {
        self.service = service
        self.router = router
    }

    // MARK: - Actions

    func onAppear() async {
        guard state == .idle else { return }
        await load()
    }

    func didPullToRefresh() async {
        await load()
    }

    func didTapRetry() async {
        await load()
    }

    func didSelect(_ post: Post) {
        router.push(.postDetail(post))
    }

    func didTapSettings() {
        router.present(.settings)
    }

    // MARK: - Private

    private func load() async {
        state = .loading
        do {
            state = .loaded(try await service.fetchPosts())
        } catch {
            state = .failed(error.localizedDescription)
        }
    }
}
