import Foundation

class SettingsManager: ObservableObject {
    static let shared = SettingsManager()
    
    @Published var refreshInterval: Int {
        willSet {
            UserDefaults.standard.set(newValue, forKey: "refreshInterval")
        }
    }
    
    @Published var notificationsEnabled: Bool {
        willSet {
            UserDefaults.standard.set(newValue, forKey: "notificationsEnabled")
        }
    }
    
    @Published var backgroundRefreshEnabled: Bool {
        willSet {
            UserDefaults.standard.set(newValue, forKey: "backgroundRefreshEnabled")
        }
    }
    
    @Published var minimumMagnitude: Double {
        willSet {
            UserDefaults.standard.set(newValue, forKey: "minimumMagnitude")
        }
    }
    
    private init() {
        // Initialize properties with default values first
        self.refreshInterval = 15
        self.notificationsEnabled = true
        self.backgroundRefreshEnabled = true
        self.minimumMagnitude = 4.0
        
        // Then load saved values if they exist
        if let savedInterval = UserDefaults.standard.object(forKey: "refreshInterval") as? Int {
            self.refreshInterval = savedInterval
        }
        
        if let savedNotifications = UserDefaults.standard.object(forKey: "notificationsEnabled") as? Bool {
            self.notificationsEnabled = savedNotifications
        }
        
        if let savedBackgroundRefresh = UserDefaults.standard.object(forKey: "backgroundRefreshEnabled") as? Bool {
            self.backgroundRefreshEnabled = savedBackgroundRefresh
        }
        
        if let savedMagnitude = UserDefaults.standard.object(forKey: "minimumMagnitude") as? Double {
            self.minimumMagnitude = savedMagnitude
        }
    }
}

extension UserDefaults {
    func hasValue(forKey key: String) -> Bool {
        return object(forKey: key) != nil
    }
} 