import SwiftUI
import MapKit

struct MapView: View {
    let earthquakes: [Earthquake]
    @State private var selectedEarthquake: Earthquake?
    @State private var cameraPosition: MapCameraPosition
    
    init(earthquakes: [Earthquake]) {
        self.earthquakes = earthquakes
        
        // If there's only one earthquake, focus on it
        if earthquakes.count == 1, let earthquake = earthquakes.first {
            _cameraPosition = State(initialValue: .region(MKCoordinateRegion(
                center: CLLocationCoordinate2D(
                    latitude: earthquake.latitude,
                    longitude: earthquake.longitude
                ),
                span: MKCoordinateSpan(latitudeDelta: 0.5, longitudeDelta: 0.5)
            )))
        } else {
            // Otherwise show Turkey's center
            _cameraPosition = State(initialValue: .region(MKCoordinateRegion(
                center: CLLocationCoordinate2D(latitude: 39.0, longitude: 35.0),
                span: MKCoordinateSpan(latitudeDelta: 10, longitudeDelta: 10)
            )))
        }
    }
    
    var body: some View {
        Map(position: $cameraPosition, interactionModes: .all) {
            ForEach(earthquakes) { earthquake in
                Annotation(
                    earthquake.location,
                    coordinate: CLLocationCoordinate2D(
                        latitude: earthquake.latitude,
                        longitude: earthquake.longitude
                    ),
                    anchor: .center
                ) {
                    ZStack {
                        Circle()
                            .fill(magnitudeColor(earthquake.magnitude))
                            .frame(width: magnitudeSize(earthquake.magnitude),
                                   height: magnitudeSize(earthquake.magnitude))
                            .opacity(0.6)
                        
                        Text(String(format: "%.1f", earthquake.magnitude))
                            .font(.caption2)
                            .foregroundColor(.white)
                            .fontWeight(.bold)
                    }
                    .onTapGesture {
                        withAnimation {
                            selectedEarthquake = earthquake
                            // Update camera position to focus on selected earthquake
                            cameraPosition = .region(MKCoordinateRegion(
                                center: CLLocationCoordinate2D(
                                    latitude: earthquake.latitude,
                                    longitude: earthquake.longitude
                                ),
                                span: MKCoordinateSpan(latitudeDelta: 0.5, longitudeDelta: 0.5)
                            ))
                        }
                    }
                }
            }
        }
        .mapStyle(.standard(elevation: .realistic))
        .navigationTitle("Earthquake Map")
        .navigationBarTitleDisplayMode(.inline)
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                Button("Reset") {
                    withAnimation {
                        // Reset to Turkey's center or specific earthquake
                        if earthquakes.count == 1, let earthquake = earthquakes.first {
                            cameraPosition = .region(MKCoordinateRegion(
                                center: CLLocationCoordinate2D(
                                    latitude: earthquake.latitude,
                                    longitude: earthquake.longitude
                                ),
                                span: MKCoordinateSpan(latitudeDelta: 0.5, longitudeDelta: 0.5)
                            ))
                        } else {
                            cameraPosition = .region(MKCoordinateRegion(
                                center: CLLocationCoordinate2D(latitude: 39.0, longitude: 35.0),
                                span: MKCoordinateSpan(latitudeDelta: 10, longitudeDelta: 10)
                            ))
                        }
                        selectedEarthquake = nil
                    }
                }
            }
        }
        .sheet(item: $selectedEarthquake) { earthquake in
            EarthquakeDetailView(earthquake: earthquake)
        }
    }
    
    private func magnitudeColor(_ magnitude: Double) -> Color {
        switch magnitude {
        case ..<2.0: return .green
        case 2.0..<4.0: return .yellow
        case 4.0..<5.0: return .orange
        default: return .red
        }
    }
    
    private func magnitudeSize(_ magnitude: Double) -> Double {
        // Scale the circle size based on magnitude
        return max(24, magnitude * 6)
    }
}

struct EarthquakeDetailView: View {
    let earthquake: Earthquake
    @Environment(\.dismiss) var dismiss
    
    var body: some View {
        NavigationView {
            List {
                Section("Location Details") {
                    LabeledContent("Location", value: earthquake.location)
                    LabeledContent("Coordinates") {
                        Text(String(format: "%.4f°N, %.4f°E",
                             earthquake.latitude, earthquake.longitude))
                    }
                }
                
                Section("Earthquake Details") {
                    LabeledContent("Magnitude", value: String(format: "%.1f", earthquake.magnitude))
                    LabeledContent("Depth", value: String(format: "%.1f km", earthquake.depth))
                    LabeledContent("Date", value: earthquake.date)
                    LabeledContent("Time", value: earthquake.time)
                    LabeledContent("Type", value: earthquake.type)
                }
            }
            .navigationTitle("Earthquake Details")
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
}
