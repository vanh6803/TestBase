import Foundation

protocol APIClientProtocol {
    func request<T: Decodable>(_ endpoint: Endpoint, as type: T.Type) async throws -> T
}

final class APIClient: APIClientProtocol {
    static let shared = APIClient()

    private let session: URLSession
    private let decoder: JSONDecoder
    private let tokenStorage: KeychainStorage

    init(
        session: URLSession = .shared,
        decoder: JSONDecoder = JSONDecoder(),
        tokenStorage: KeychainStorage = KeychainStorage()
    ) {
        self.session = session
        self.decoder = decoder
        self.tokenStorage = tokenStorage
    }

    func request<T: Decodable>(_ endpoint: Endpoint, as type: T.Type = T.self) async throws -> T {
        var request = try endpoint.makeRequest()
        if let token = tokenStorage.read(Constants.Keychain.accessToken) {
            request.setValue("Bearer \(token)", forHTTPHeaderField: "Authorization")
        }

        AppLogger.debug("→ \(request.httpMethod ?? "") \(request.url?.absoluteString ?? "")", category: .network)

        let data: Data
        let response: URLResponse
        do {
            (data, response) = try await session.data(for: request)
        } catch let error as URLError where error.code == .notConnectedToInternet {
            throw NetworkError.noConnection
        } catch {
            throw NetworkError.unknown(error.localizedDescription)
        }

        guard let http = response as? HTTPURLResponse else { throw NetworkError.invalidResponse }
        AppLogger.debug("← \(http.statusCode) \(request.url?.absoluteString ?? "")", category: .network)

        switch http.statusCode {
        case 200..<300: break
        case 401: throw NetworkError.unauthorized
        default: throw NetworkError.server(statusCode: http.statusCode)
        }

        do {
            return try decoder.decode(T.self, from: data)
        } catch {
            AppLogger.error("Decode \(T.self) failed: \(error)", category: .network)
            throw NetworkError.decoding
        }
    }
}
