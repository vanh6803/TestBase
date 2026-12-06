import Foundation

@MainActor
final class PostDetailViewModel: ObservableObject {
    @Published private(set) var post: Post

    private let router: NavigationRouter

    init(post: Post, router: NavigationRouter = .shared) {
        self.post = post
        self.router = router
    }

    func didTapBackToHome() {
        router.popToRoot()
    }
}
