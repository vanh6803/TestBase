import Foundation

enum NetworkError: LocalizedError, Equatable {
    case invalidURL
    case invalidResponse
    case unauthorized
    case server(statusCode: Int)
    case decoding
    case noConnection
    case unknown(String)

    var errorDescription: String? {
        switch self {
        case .invalidURL, .invalidResponse: return "error.generic".localized
        case .unauthorized: return "error.unauthorized".localized
        case .server(let code): return "error.server".localized(code)
        case .decoding: return "error.decoding".localized
        case .noConnection: return "error.no_connection".localized
        case .unknown(let message): return message
        }
    }
}
