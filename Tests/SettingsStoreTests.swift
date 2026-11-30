import Foundation

@main
struct SettingsStoreTests {
    static func main() {
        let domain = "dev.local.mac-sysmonitor.tests.\(UUID())"
        let defaults = UserDefaults(suiteName: domain)!
        defer { defaults.removePersistentDomain(forName: domain) }

        let fresh = SettingsStore(defaults: defaults, domain: domain)
        precondition(!fresh.hasConfiguration)
        _ = fresh.apply(SettingsChanges())
        precondition(SettingsStore(defaults: defaults, domain: domain).hasConfiguration)

        defaults.removePersistentDomain(forName: domain)
        defaults.set(true, forKey: "metric.CPU.enabled")
        precondition(SettingsStore(defaults: defaults, domain: domain).hasConfiguration)
        print("Passed new, saved-default, and existing configuration checks.")
    }
}
