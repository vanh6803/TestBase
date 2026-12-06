@testable import TestBase

final class MockPostService: PostServiceProtocol {
    var postsResult: Result<[Post], Error> = .success([])
    var postResult: Result<Post, Error> = .failure(NetworkError.invalidResponse)

    func fetchPosts() async throws -> [Post] {
        try postsResult.get()
    }

    func fetchPost(id: Int) async throws -> Post {
        try postResult.get()
    }
}

extension Post {
    static func stub(id: Int = 1) -> Post {
        Post(id: id, userId: 1, title: "Title \(id)", body: "Body \(id)")
    }
}
