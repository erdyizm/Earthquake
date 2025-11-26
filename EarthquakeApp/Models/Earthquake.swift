import Foundation

struct Earthquake: Identifiable {
    let id = UUID()
    let date: String
    let time: String
    let latitude: Double
    let longitude: Double
    let depth: Double
    let magnitude: Double
    let location: String
    let type: String
    
    // Raw string line from the website
    init?(from line: String) {
        // Split the line by whitespace, keeping only non-empty components
        let components = line.components(separatedBy: .whitespacesAndNewlines).filter { !$0.isEmpty }
        
        // Check if we have enough components
        guard components.count >= 9 else { return nil }
        
        self.date = components[0]
        self.time = components[1]
        
        // Convert string values to Double, using nil-coalescing for safety
        self.latitude = Double(components[2]) ?? 0.0
        self.longitude = Double(components[3]) ?? 0.0
        self.depth = Double(components[4]) ?? 0.0
        
        // Get the largest magnitude (ML, MD, or Mw)
        let magnitudes = [
            Double(components[6]),  // ML
            Double(components[5]),  // MD
            Double(components[7])   // Mw
        ].compactMap { $0 }
        self.magnitude = magnitudes.max() ?? 0.0
        
        // Join remaining components for location
        let locationStartIndex = 8
        let locationEndIndex = components.count - 1
        
        // Check if we have valid indices for location
        guard locationStartIndex < locationEndIndex,
              locationStartIndex < components.count,
              locationEndIndex < components.count else {
            return nil
        }
        
        // Get location and type
        if locationStartIndex == locationEndIndex {
            self.location = components[locationStartIndex]
            self.type = "İlksel" // Default type if not provided
        } else {
            self.location = components[locationStartIndex..<locationEndIndex].joined(separator: " ")
            self.type = components[locationEndIndex]
        }
    }
}
