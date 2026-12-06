import Foundation

enum PostEndpoint: Endpoint {
    case list
    case detail(id: Int)

    var path: String {
        switch self {
        case .list: return "posts"
        case .detail(let id): return "posts/\(id)"
        }
    }
}
