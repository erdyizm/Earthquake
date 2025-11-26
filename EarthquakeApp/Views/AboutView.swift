import SwiftUI

struct AboutView: View {
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: 24) {
                    // App Icon and Title
                    VStack(spacing: 16) {
                        Image(systemName: "globe.americas.fill")
                            .font(.system(size: 80))
                            .foregroundColor(.blue)
                        
                        Text("Earthquake App")
                            .font(.largeTitle)
                            .fontWeight(.bold)
                        
                        Text("Stay informed about recent earthquakes")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                            .multilineTextAlignment(.center)
                    }
                    .padding(.top, 20)
                    
                    // App Information
                    VStack(spacing: 16) {
                        InfoRow(title: "Version", value: appVersion)
                        InfoRow(title: "Build", value: buildNumber)
                        InfoRow(title: "Data Source", value: "USGS Earthquake API")
                        InfoRow(title: "Last Updated", value: "2024")
                    }
                    .padding(.horizontal)
                    
                    // Description
                    VStack(alignment: .leading, spacing: 12) {
                        Text("About This App")
                            .font(.headline)
                            .fontWeight(.semibold)
                        
                        Text("This app provides real-time earthquake information from the United States Geological Survey (USGS). Stay informed about seismic activity around the world with detailed information including magnitude, location, depth, and timing.")
                            .font(.body)
                            .foregroundColor(.secondary)
                    }
                    .padding(.horizontal)
                    
                    // Features
                    VStack(alignment: .leading, spacing: 12) {
                        Text("Features")
                            .font(.headline)
                            .fontWeight(.semibold)
                        
                        FeatureRow(icon: "map.fill", text: "Interactive map view")
                        FeatureRow(icon: "bell.fill", text: "Push notifications")
                        FeatureRow(icon: "arrow.clockwise", text: "Automatic data refresh")
                        FeatureRow(icon: "gear", text: "Customizable settings")
                        FeatureRow(icon: "location.fill", text: "Location-based alerts")
                    }
                    .padding(.horizontal)
                    
                    // Credits
                    VStack(alignment: .leading, spacing: 12) {
                        Text("Credits")
                            .font(.headline)
                            .fontWeight(.semibold)
                        
                        Text("Earthquake data provided by the United States Geological Survey (USGS)")
                            .font(.caption)
                            .foregroundColor(.secondary)
                        
                        Text("Application by Erdi")
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                    .padding(.horizontal)
                    
                    // Legal
                    VStack(alignment: .leading, spacing: 8) {
                        Text("Legal")
                            .font(.headline)
                            .fontWeight(.semibold)
                        
                        Text("This app is for informational purposes only. Always follow official emergency guidelines during seismic events.")
                            .font(.caption)
                            .foregroundColor(.secondary)
                    }
                    .padding(.horizontal)
                    
                    Spacer(minLength: 20)
                }
            }
            .navigationTitle("About")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Done") {
                        dismiss()
                    }
                }
            }
        }
    }
    
    private var appVersion: String {
        Bundle.main.infoDictionary?["CFBundleShortVersionString"] as? String ?? "1.0"
    }
    
    private var buildNumber: String {
        Bundle.main.infoDictionary?["CFBundleVersion"] as? String ?? "1"
    }
}

struct InfoRow: View {
    let title: String
    let value: String
    
    var body: some View {
        HStack {
            Text(title)
                .font(.body)
            Spacer()
            Text(value)
                .font(.body)
                .foregroundColor(.secondary)
        }
    }
}

struct FeatureRow: View {
    let icon: String
    let text: String
    
    var body: some View {
        HStack(spacing: 12) {
            Image(systemName: icon)
                .foregroundColor(.blue)
                .frame(width: 20)
            Text(text)
                .font(.body)
            Spacer()
        }
    }
}

#Preview {
    AboutView()
}
