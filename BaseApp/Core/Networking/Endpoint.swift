import Foundation

/// Mô tả một API: đường dẫn, method, query, body.
protocol Endpoint {
    var path: String { get }
    var method: HTTPMethod { get }
    var queryItems: [URLQueryItem] { get }
    var headers: [String: String] { get }
    var body: Encodable? { get }
}

extension Endpoint {
    var method: HTTPMethod { .get }
    var queryItems: [URLQueryItem] { [] }
    var headers: [String: String] { [:] }
    var body: Encodable? { nil }

    func makeRequest(baseURL: URL = APIConfig.baseURL, encoder: JSONEncoder = JSONEncoder()) throws -> URLRequest {
        guard var components = URLComponents(
            url: baseURL.appendingPathComponent(path),
            resolvingAgainstBaseURL: false
        ) else {
            throw NetworkError.invalidURL
        }
        if !queryItems.isEmpty {
            components.queryItems = queryItems
        }
        guard let url = components.url else { throw NetworkError.invalidURL }

        var request = URLRequest(url: url, timeoutInterval: APIConfig.timeout)
        request.httpMethod = method.rawValue
        APIConfig.defaultHeaders.merging(headers) { _, new in new }
            .forEach { request.setValue($0.value, forHTTPHeaderField: $0.key) }
        if let body {
            request.httpBody = try encoder.encode(body)
        }
        return request
    }
}
