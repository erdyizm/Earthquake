import SwiftUI

struct SettingsView: View {
    @StateObject private var settings = SettingsManager.shared
    @State private var showingAbout = false
    
    private let refreshIntervals = [5, 15, 30, 60, 120] // minutes
    private let magnitudeRanges = [3.0, 3.5, 4.0, 4.5, 5.0, 5.5, 6.0]
    
    var body: some View {
        NavigationView {
            Form {
                Section(header: Text("Background Refresh")) {
                    Toggle("Enable Background Refresh", isOn: $settings.backgroundRefreshEnabled)
                    
                    if settings.backgroundRefreshEnabled {
                        Picker("Refresh Interval", selection: $settings.refreshInterval) {
                            ForEach(refreshIntervals, id: \.self) { interval in
                                Text("\(interval) minutes").tag(interval)
                            }
                        }
                    }
                }
                
                Section(header: Text("Notifications")) {
                    Toggle("Enable Notifications", isOn: $settings.notificationsEnabled)
                    
                    if settings.notificationsEnabled {
                        Picker("Minimum Magnitude", selection: $settings.minimumMagnitude) {
                            ForEach(magnitudeRanges, id: \.self) { magnitude in
                                Text("M\(String(format: "%.1f", magnitude))").tag(magnitude)
                            }
                        }
                    }
                }
                
                Section(header: Text("About")) {
                    Button(action: {
                        showingAbout = true
                    }) {
                        HStack {
                            Text("About Earthquake App")
                            Spacer()
                            Image(systemName: "chevron.right")
                                .foregroundColor(.secondary)
                                .font(.caption)
                        }
                    }
                    .foregroundColor(.primary)
                    
                    HStack {
                        Text("Version")
                        Spacer()
                        Text(Bundle.main.infoDictionary?["CFBundleShortVersionString"] as? String ?? "1.0")
                            .foregroundColor(.secondary)
                    }
                }
            }
            .navigationTitle("Settings")
            .sheet(isPresented: $showingAbout) {
                AboutView()
            }
        }
    }
}

#Preview {
    SettingsView()
} 