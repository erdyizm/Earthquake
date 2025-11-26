import SwiftUI

struct ContentView: View {
    @StateObject private var viewModel = EarthquakeViewModel()
    @State private var showingMap = false
    @State private var showingSettings = false
    @EnvironmentObject private var settings: SettingsManager
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                if let lastUpdate = viewModel.lastUpdateTime {
                    HStack {
                        Text("Last updated: \(lastUpdate.formatted(date: .omitted, time: .shortened))")
                            .font(.caption)
                            .foregroundColor(.secondary)
                            .padding(.horizontal)
                        Spacer()
                    }
                    .padding(.vertical, 4)
                    .background(Color(.systemBackground))
                }
                
            List {
                if viewModel.isLoading {
                    ProgressView()
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                } else if let error = viewModel.error {
                    Text("Error: \(error.localizedDescription)")
                        .foregroundColor(.red)
                } else {
                    ForEach(viewModel.earthquakes) { earthquake in
                        NavigationLink {
                            MapView(earthquakes: [earthquake])
                        } label: {
                            EarthquakeRow(earthquake: earthquake)
                            }
                        }
                    }
                }
            }
            .navigationTitle("Recent Earthquakes")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    HStack {
                        Button(action: {
                            showingSettings = true
                        }) {
                            Image(systemName: "gear")
                        }
                        
                        Button(action: {
                            showingMap = true
                        }) {
                            Image(systemName: "map")
                        }
                        
                        Button(action: {
                            viewModel.fetchEarthquakes()
                        }) {
                            Image(systemName: "arrow.clockwise")
                        }
                    }
                }
            }
            .sheet(isPresented: $showingMap) {
                NavigationStack {
                    MapView(earthquakes: viewModel.earthquakes)
                }
            }
            .sheet(isPresented: $showingSettings) {
                SettingsView()
            }
        }
        .onAppear {
            viewModel.fetchEarthquakes()
        }
        .onReceive(NotificationCenter.default.publisher(for: .newEarthquakeData)) { _ in
            // Refresh the view model when new data is available from background
            viewModel.fetchEarthquakes()
        }
    }
}

// Add this struct for the earthquake row view
struct EarthquakeRow: View {
    let earthquake: Earthquake
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            HStack {
                Text(earthquake.location)
                    .font(.headline)
                    .lineLimit(1)
                Spacer()
                Text("M\(String(format: "%.1f", earthquake.magnitude))")
                    .font(.system(.headline, design: .rounded))
                    .foregroundColor(magnitudeColor(earthquake.magnitude))
            }
            
            HStack {
                Text("\(earthquake.date) \(earthquake.time)")
                    .font(.subheadline)
                    .foregroundColor(.secondary)
                Spacer()
                Text("Depth: \(String(format: "%.1f", earthquake.depth)) km")
                    .font(.subheadline)
                    .foregroundColor(.secondary)
            }
        }
        .padding(.vertical, 4)
    }
    
    private func magnitudeColor(_ magnitude: Double) -> Color {
        switch magnitude {
        case ..<2.0: return .green
        case 2.0..<4.0: return .yellow
        case 4.0..<5.0: return .orange
        default: return .red
        }
    }
}

#Preview {
    ContentView()
        .environmentObject(SettingsManager.shared)
}
