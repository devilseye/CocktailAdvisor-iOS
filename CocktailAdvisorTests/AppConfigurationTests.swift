import Foundation
import Testing
@testable import CocktailAdvisor

struct AppConfigurationTests {
    @Test func unsetURLIsSupportedByBootstrap() throws {
        let config = try AppConfiguration(environment: "development", apiBaseURL: nil)
        #expect(config.environment == .development)
        #expect(config.apiBaseURL == nil)
    }

    @Test func httpsURLIsAccepted() throws {
        let config = try AppConfiguration(environment: "production", apiBaseURL: "https://example.invalid/api")
        #expect(config.environment == .production)
        #expect(config.apiBaseURL?.absoluteString == "https://example.invalid/api")
    }

    @Test(arguments: [nil, "", "staging"] as [String?])
    func unknownEnvironmentIsRejected(environment: String?) {
        #expect(throws: AppConfiguration.ValidationError.invalidEnvironment) {
            try AppConfiguration(environment: environment, apiBaseURL: nil)
        }
    }

    @Test(arguments: ["http://example.invalid", "https:relative", "https://user:pass@example.invalid", "https://example.invalid?token=secret", "https://example.invalid/#fragment"])
    func unsafeURLIsRejected(url: String) {
        #expect(throws: AppConfiguration.ValidationError.invalidAPIBaseURL) {
            try AppConfiguration(environment: "production", apiBaseURL: url)
        }
    }
}
