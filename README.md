# WeatherNow - iOS Weather Application

A modern, location-aware iOS weather app built with Swift and SwiftUI that delivers real-time weather updates with a beautiful, animated interface.

## Features

### Core Functionality
- **Automatic Location Detection**: Uses CoreLocation to automatically fetch weather for your current location
- **Real-time Weather Data**: Integrates with OpenWeatherMap API for accurate, up-to-date weather information
- **5-Day Forecast**: View detailed weather predictions for the next 5 days
- **City Search**: Search and view weather for any city worldwide
- **Pull-to-Refresh**: Swipe down to refresh weather data instantly
- **Offline Caching**: Access last fetched weather data even without internet connection

### User Interface
- **Dynamic Background**: Background colors change based on current weather conditions (sunny, rainy, cloudy, etc.)
- **Smooth Animations**: Animated transitions between different weather states
- **SF Symbols Integration**: Native Apple icons for consistent, professional look
- **Responsive Design**: Optimized for all iPhone screen sizes following Apple's Human Interface Guidelines
- **Dark Mode Support**: Adapts to system appearance settings

### Weather Details
- Current temperature with feels-like value
- High and low temperatures
- Weather condition description
- Humidity percentage
- Wind speed and direction
- Visibility distance
- Sunrise and sunset times

## Architecture

### MVVM Pattern
The app follows the Model-View-ViewModel architectural pattern for clean separation of concerns:

**Models** (`WeatherModels.swift`)
- `WeatherResponse`: Main weather data structure
- `ForecastResponse`: 5-day forecast data
- All models implement `Codable` for JSON parsing

**ViewModels** (`WeatherViewModel.swift`)
- Manages weather data state
- Handles API calls and data transformations
- Provides formatted data to views
- Implements caching logic

**Views** (`ContentView.swift`)
- SwiftUI views bound to ViewModel published properties
- Reactive UI updates
- Custom weather cards and forecast components

**Services**
- `WeatherService.swift`: REST API networking with async/await
- `LocationService.swift`: CoreLocation wrapper with ObservableObject

## Technical Stack

- **Language**: Swift 5.9+
- **Framework**: SwiftUI
- **Minimum iOS**: 16.0+
- **Architecture**: MVVM (Model-View-ViewModel)
- **Networking**: URLSession with async/await
- **Location**: CoreLocation
- **API**: OpenWeatherMap REST API
- **Data Persistence**: UserDefaults for caching

## Setup Instructions

### Prerequisites
- Xcode 15.0 or later
- macOS Ventura or later
- OpenWeatherMap API key (free tier available)

### Step 1: Get API Key
1. Visit [OpenWeatherMap](https://openweathermap.org/api)
2. Sign up for a free account
3. Generate an API key from your account dashboard
4. Copy the API key (you'll need it in Step 3)

### Step 2: Create Xcode Project
1. Open Xcode
2. Select "Create a new Xcode project"
3. Choose "iOS" → "App"
4. Configure your project:
   - Product Name: `WeatherNow`
   - Team: Select your team
   - Organization Identifier: `com.yourname.weathernow`
   - Interface: SwiftUI
   - Language: Swift
   - Storage: None
5. Choose a location and create the project

### Step 3: Add Project Files
1. In the project navigator, delete the default `ContentView.swift` file
2. Create the following folder structure in your project:
   ```
   WeatherNow/
   ├── WeatherNowApp.swift
   ├── Models/
   │   └── WeatherModels.swift
   ├── ViewModels/
   │   └── WeatherViewModel.swift
   ├── Views/
   │   └── ContentView.swift
   └── Services/
       ├── WeatherService.swift
       └── LocationService.swift
   ```
3. Right-click on "WeatherNow" in the project navigator
4. Select "Add Files to WeatherNow"
5. Add all the provided Swift files to their respective folders

### Step 4: Configure API Key
1. Open `Services/WeatherService.swift`
2. Find the line: `private let apiKey = "YOUR_API_KEY_HERE"`
3. Replace `YOUR_API_KEY_HERE` with your actual OpenWeatherMap API key
4. Save the file

### Step 5: Configure Info.plist
1. Open your project's `Info.plist` file
2. Add the following key-value pair:
   - Key: `Privacy - Location When In Use Usage Description`
   - Type: String
   - Value: `WeatherNow needs your location to provide accurate weather information for your area`

Alternatively, add this XML to your Info.plist:
```xml
<key>NSLocationWhenInUseUsageDescription</key>
<string>WeatherNow needs your location to provide accurate weather information for your area</string>
```

### Step 6: Build and Run
1. Select your target device or simulator (iPhone 14 or later recommended)
2. Press ⌘R or click the Run button
3. Allow location permissions when prompted
4. The app will automatically fetch weather for your location

## Project Structure

```
WeatherNow/
│
├── WeatherNowApp.swift          # App entry point
├── Info.plist                   # App configuration and permissions
│
├── Models/
│   └── WeatherModels.swift      # Data models for API responses
│
├── ViewModels/
│   └── WeatherViewModel.swift   # Business logic and state management
│
├── Views/
│   └── ContentView.swift        # Main UI with all components
│
└── Services/
    ├── WeatherService.swift     # API networking layer
    └── LocationService.swift    # CoreLocation wrapper
```

## Key Implementation Details

### Async/Await Networking
```swift
func fetchWeather(latitude: Double, longitude: Double) async throws -> WeatherResponse {
    let url = URL(string: "\(baseURL)/weather?lat=\(latitude)&lon=\(longitude)&appid=\(apiKey)")!
    let (data, _) = try await URLSession.shared.data(from: url)
    return try JSONDecoder().decode(WeatherResponse.self, from: data)
}
```

### CoreLocation Integration
```swift
locationManager.requestWhenInUseAuthorization()
locationManager.requestLocation()

func locationManager(_ manager: CLLocationManager, didUpdateLocations locations: [CLLocation]) {
    self.location = locations.last
}
```

### Dynamic UI Updates
```swift
@Published var currentWeather: WeatherResponse?

// View automatically updates when weather changes
Text(viewModel.formatTemperature(weather.main.temp))
```

### Pull-to-Refresh
```swift
ScrollView {
    // Weather content
}
.refreshable {
    await viewModel.refreshWeather()
}
```

## API Endpoints Used

- **Current Weather**: `https://api.openweathermap.org/data/2.5/weather`
- **5-Day Forecast**: `https://api.openweathermap.org/data/2.5/forecast`

Both endpoints return data in metric units (Celsius, m/s for wind)

## Features to Add (Future Enhancements)

- [ ] Weather alerts and severe weather warnings
- [ ] Hourly forecast view
- [ ] Widget support for home screen
- [ ] Multiple saved locations
- [ ] Weather radar maps
- [ ] Historical weather data
- [ ] Custom notification settings
- [ ] Apple Watch companion app
- [ ] Share weather feature
- [ ] Weather charts and graphs

## Troubleshooting

### Location Not Working
- Ensure location permissions are granted in Settings → Privacy → Location Services
- Check that location services are enabled on the device
- Verify Info.plist has the correct usage description

### API Errors
- Verify your API key is correct in `WeatherService.swift`
- Check that your API key is activated (may take a few minutes after creation)
- Ensure you're not exceeding the free tier limits (60 calls/minute, 1,000,000 calls/month)

### Build Errors
- Make sure minimum deployment target is iOS 16.0 or later
- Clean build folder (Shift + Command + K)
- Reset package caches if using any packages

### App Crashes
- Check console for error messages
- Ensure all required permissions are set in Info.plist
- Verify internet connection is available

## License

This project is created for educational purposes. Please refer to OpenWeatherMap's terms of service for API usage restrictions.

## Resources

- [OpenWeatherMap API Documentation](https://openweathermap.org/api)
- [Apple SwiftUI Documentation](https://developer.apple.com/documentation/swiftui/)
- [Apple CoreLocation Documentation](https://developer.apple.com/documentation/corelocation)
- [Apple Human Interface Guidelines](https://developer.apple.com/design/human-interface-guidelines/)

## Credits

Built with Swift and SwiftUI for iOS
Weather data powered by OpenWeatherMap
