import Foundation
import OSLog

enum AppLogger {
    enum Category: String {
        case app, network, ui, storage
    }

    static func debug(_ message: String, category: Category = .app) {
        #if DEBUG
        logger(category).debug("\(message, privacy: .public)")
        #endif
    }

    static func info(_ message: String, category: Category = .app) {
        logger(category).info("\(message, privacy: .public)")
    }

    static func error(_ message: String, category: Category = .app) {
        logger(category).error("\(message, privacy: .public)")
    }

    private static func logger(_ category: Category) -> Logger {
        Logger(subsystem: Bundle.main.bundleIdentifier ?? "TestBase", category: category.rawValue)
    }
}
