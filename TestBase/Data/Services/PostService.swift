import Foundation

protocol PostServiceProtocol {
    func fetchPosts() async throws -> [Post]
    func fetchPost(id: Int) async throws -> Post
}

final class PostService: PostServiceProtocol {
    private let client: APIClientProtocol

    init(client: APIClientProtocol = APIClient.shared) {
        self.client = client
    }

    func fetchPosts() async throws -> [Post] {
        try await client.request(PostEndpoint.list, as: [Post].self)
    }

    func fetchPost(id: Int) async throws -> Post {
        try await client.request(PostEndpoint.detail(id: id), as: Post.self)
    }
}
