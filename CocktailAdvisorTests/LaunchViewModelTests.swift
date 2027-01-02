import Testing
@testable import CocktailAdvisor

struct LaunchViewModelTests {
    @MainActor @Test func injectedValidConfigurationIsReady() throws {
        let config = try AppConfiguration(environment: "development", apiBaseURL: nil)
        let model = LaunchViewModel(provider: ConfigurationLaunchStatusProvider(configuration: config))
        #expect(model.status == .ready)
    }

    @MainActor @Test func missingConfigurationIsNotReady() {
        let model = LaunchViewModel(provider: ConfigurationLaunchStatusProvider(configuration: nil))
        #expect(model.status == .invalidConfiguration)
    }
}
