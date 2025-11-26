import Foundation
import Combine

class EarthquakeViewModel: ObservableObject {
    @Published var earthquakes: [Earthquake] = []
    @Published var isLoading = false
    @Published var error: Error?
    @Published var lastUpdateTime: Date?
    
    private let url = URL(string: "http://www.koeri.boun.edu.tr/scripts/lst0.asp")!
    private let settings = SettingsManager.shared
    
    func fetchEarthquakes(completion: ((Bool) -> Void)? = nil) {
        isLoading = true
        error = nil
        
        let currentEarthquakes = earthquakes // Capture current state
        
        URLSession.shared.dataTask(with: url) { [weak self] data, response, error in
            DispatchQueue.main.async {
                guard let self = self else { return }
                self.isLoading = false
                
                if let error = error {
                    self.error = error
                    completion?(false)
                    return
                }
                
                guard let data = data,
                      let content = String(data: data, encoding: .windowsCP1254) else {
                    self.error = NSError(domain: "", code: -1, userInfo: [NSLocalizedDescriptionKey: "Invalid data"])
                    completion?(false)
                    return
                }
                
                // Split the content into lines
                let lines = content.components(separatedBy: .newlines)
                
                // Find the start and end of earthquake data
                guard let startIndex = lines.firstIndex(where: { $0.contains("Tarih") }) else {
                    self.error = NSError(domain: "", code: -1, userInfo: [NSLocalizedDescriptionKey: "Could not find start of earthquake data"])
                    completion?(false)
                    return
                }
                
                // Parse earthquake data
                let earthquakeLines = lines[(startIndex + 3)...].prefix(500) // Limit to first 500 entries
                let newEarthquakes = earthquakeLines
                    .filter { !$0.trimmingCharacters(in: .whitespacesAndNewlines).isEmpty }
                    .compactMap { Earthquake(from: $0) }
                
                if newEarthquakes.isEmpty {
                    self.error = NSError(domain: "", code: -1, userInfo: [NSLocalizedDescriptionKey: "No valid earthquake data found"])
                    completion?(false)
                    return
                }
                
                // Update last update time
                self.lastUpdateTime = Date()
                
                // Check for significant earthquakes using the captured currentEarthquakes
                self.checkForSignificantEarthquakes(newEarthquakes: newEarthquakes, currentEarthquakes: currentEarthquakes)
                
                self.earthquakes = newEarthquakes
                completion?(true)
            }
        }.resume()
    }
    
    private func checkForSignificantEarthquakes(newEarthquakes: [Earthquake], currentEarthquakes: [Earthquake]) {
        // Get the most recent earthquake from the new data
        guard let mostRecentEarthquake = newEarthquakes.first else { return }
        
        // Check if notifications are enabled and if it's a significant earthquake
        if settings.notificationsEnabled && mostRecentEarthquake.magnitude >= settings.minimumMagnitude {
            // Check if we already have this earthquake in our list using the passed currentEarthquakes
            if !currentEarthquakes.contains(where: { $0.date == mostRecentEarthquake.date && $0.time == mostRecentEarthquake.time }) {
                // This is a new significant earthquake, send notification
                NotificationManager.shared.scheduleNotification(for: mostRecentEarthquake)
            }
        }
    }
}
