# EarthquakeApp

A modern iOS earthquake tracking application built with SwiftUI that provides real-time earthquake data and notifications.

![iOS](https://img.shields.io/badge/iOS-15.0+-blue.svg)
![Swift](https://img.shields.io/badge/Swift-5.0-orange.svg)
![SwiftUI](https://img.shields.io/badge/SwiftUI-3.0-green.svg)

## Features

### 🌍 Core Functionality
- **Real-Time Earthquake Data**: Track earthquakes worldwide
- **Interactive Map**: Visualize earthquake locations on an interactive map
- **Detailed Information**: View magnitude, location, depth, and time for each earthquake
- **Push Notifications**: Get notified about significant earthquakes
- **Customizable Settings**: Configure notification preferences and filters

### 📱 User Interface
- **SwiftUI Design**: Modern, native iOS interface
- **Map Integration**: Interactive MapView for earthquake visualization
- **List View**: Browse earthquakes in a clean, organized list
- **About Section**: Learn more about the app and earthquake data sources

### ⚙️ Settings & Customization
- **Notification Preferences**: Configure when and how you receive alerts
- **Filter Options**: Set magnitude thresholds and location filters
- **Data Refresh**: Control update frequency

## Screenshots

> Add screenshots of your app here

## Requirements

- iOS 15.0 or later
- Xcode 14.0 or later
- Swift 5.0 or later

## Installation

### From Source

1. Clone the repository:
```bash
git clone https://github.com/erdyizm/EarthquakeApp.git
cd EarthquakeApp
```

2. Open the project in Xcode:
```bash
open EarthquakeApp.xcodeproj
```

3. Build and run:
   - Select a simulator or device
   - Press `⌘ + R` to build and run

## Project Structure

```
EarthquakeApp/
├── EarthquakeApp/
│   ├── Models/
│   │   └── Earthquake.swift        # Earthquake data model
│   ├── ViewModels/
│   │   └── EarthquakeViewModel.swift  # Business logic
│   ├── Views/
│   │   ├── AboutView.swift         # About screen
│   │   └── SettingsView.swift      # Settings screen
│   ├── Managers/
│   │   ├── NotificationManager.swift  # Push notifications
│   │   └── SettingsManager.swift   # User preferences
│   ├── ContentView.swift           # Main view
│   ├── MapView.swift               # Map visualization
│   └── EarthquakeAppApp.swift      # App entry point
├── EarthquakeAppTests/
└── EarthquakeAppUITests/
```

## Architecture

The app follows the MVVM (Model-View-ViewModel) architecture pattern:

- **Models**: Data structures for earthquakes
- **Views**: SwiftUI views for UI presentation
- **ViewModels**: Business logic and data management
- **Managers**: Specialized services (notifications, settings)

## Data Source

Earthquake data is sourced from reliable seismic monitoring services (e.g., USGS Earthquake API).

## Permissions

The app requires the following permissions:
- **Location Services**: To show earthquakes near your location
- **Notifications**: To send earthquake alerts

## Contributing

Contributions are welcome! Please feel free to submit a Pull Request.

1. Fork the repository
2. Create your feature branch (`git checkout -b feature/AmazingFeature`)
3. Commit your changes (`git commit -m 'Add some AmazingFeature'`)
4. Push to the branch (`git push origin feature/AmazingFeature`)
5. Open a Pull Request

## License

This project is licensed under the MIT License - see the [LICENSE](LICENSE) file for details.

## Author

**erdyizm** - [GitHub](https://github.com/erdyizm)

## Acknowledgments

- Built with [SwiftUI](https://developer.apple.com/xcode/swiftui/)
- Earthquake data provided by seismic monitoring services
- Map integration using MapKit

## Support

If you encounter any issues or have questions, please [open an issue](https://github.com/erdyizm/EarthquakeApp/issues).

---

Stay informed, stay safe 🌍
