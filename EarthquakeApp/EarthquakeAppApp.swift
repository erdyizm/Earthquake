import SwiftUI
import UserNotifications

@main
struct EarthquakeAppApp: App {
    @Environment(\.scenePhase) private var scenePhase
    @StateObject private var settings = SettingsManager.shared
    @StateObject private var viewModel = EarthquakeViewModel()
    
    init() {
        // Initialize notification manager
        _ = NotificationManager.shared
    }
    
    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(settings)
                .environmentObject(viewModel)
                .onAppear {
                    viewModel.fetchEarthquakes()
                }
                .onReceive(NotificationCenter.default.publisher(for: UIApplication.willEnterForegroundNotification)) { _ in
                    viewModel.fetchEarthquakes()
                }
                .onReceive(NotificationCenter.default.publisher(for: UIApplication.didBecomeActiveNotification)) { _ in
                    viewModel.fetchEarthquakes()
                }
        }
        .onChange(of: scenePhase) { newPhase in
            switch newPhase {
            case .active:
                viewModel.fetchEarthquakes()
            case .inactive, .background:
                break
            @unknown default:
                break
            }
        }
    }
}

extension Notification.Name {
    static let newEarthquakeData = Notification.Name("newEarthquakeData")
}
