enum LaunchStatus: Equatable, Sendable {
    case ready
    case invalidConfiguration
}

protocol LaunchStatusProviding: Sendable {
    func status() -> LaunchStatus
}
