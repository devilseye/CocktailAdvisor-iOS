import Foundation

enum AppEnvironment: String, Sendable {
    case development
    case production
}

struct AppConfiguration: Equatable, Sendable {
    let environment: AppEnvironment
    let apiBaseURL: URL?

    enum ValidationError: Error, Equatable {
        case invalidEnvironment
        case invalidAPIBaseURL
    }

    init(environment: String?, apiBaseURL: String?) throws {
        guard let environment, let value = AppEnvironment(rawValue: environment) else {
            throw ValidationError.invalidEnvironment
        }
        self.environment = value

        guard let raw = apiBaseURL, !raw.isEmpty else {
            self.apiBaseURL = nil
            return
        }
        guard let parts = URLComponents(string: raw),
              parts.scheme?.lowercased() == "https",
              let host = parts.host, !host.isEmpty,
              parts.user == nil, parts.password == nil,
              parts.query == nil, parts.fragment == nil,
              let url = parts.url else {
            throw ValidationError.invalidAPIBaseURL
        }
        self.apiBaseURL = url
    }

    static func load(from bundle: Bundle = .main) throws -> Self {
        try Self(
            environment: bundle.object(forInfoDictionaryKey: "CAEnvironment") as? String,
            apiBaseURL: bundle.object(forInfoDictionaryKey: "CAAPIBaseURL") as? String
        )
    }
}
