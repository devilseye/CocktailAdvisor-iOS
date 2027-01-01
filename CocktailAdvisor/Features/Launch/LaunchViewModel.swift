import Observation

@MainActor
@Observable
final class LaunchViewModel {
    private(set) var status: LaunchStatus

    init(provider: any LaunchStatusProviding) {
        status = provider.status()
    }
}
