import Foundation

enum APIConfig {
    /// Đổi sang API thật của dự án.
    static let baseURL = URL(string: "https://jsonplaceholder.typicode.com")!
    static let timeout: TimeInterval = 30
    static let defaultHeaders: [String: String] = [
        "Accept": "application/json",
        "Content-Type": "application/json",
    ]
}
