struct ConfigurationLaunchStatusProvider: LaunchStatusProviding {
    let configuration: AppConfiguration?

    func status() -> LaunchStatus {
        configuration == nil ? .invalidConfiguration : .ready
    }
}
