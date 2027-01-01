import SwiftUI

@main
@MainActor
struct CocktailAdvisorApp: App {
    @State private var model = LaunchViewModel(
        provider: ConfigurationLaunchStatusProvider(configuration: try? AppConfiguration.load())
    )

    var body: some Scene {
        WindowGroup {
            LaunchView(model: model)
        }
    }
}
