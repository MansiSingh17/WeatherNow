# WeatherNow Architecture Diagram

## 🏛️ Application Architecture Overview

```
┌─────────────────────────────────────────────────────────────┐
│                     WeatherNow App                          │
│                   (WeatherNowApp.swift)                     │
└─────────────────────────────────────────────────────────────┘
                            │
                            ↓
┌─────────────────────────────────────────────────────────────┐
│                      ContentView                             │
│                   (Main UI Container)                        │
│  ┌────────────────────────────────────────────────────┐    │
│  │  • HeaderView (Location + Search)                  │    │
│  │  • CurrentWeatherView (Temp + Icon)                │    │
│  │  • WeatherDetailsView (Humidity, Wind, etc)        │    │
│  │  • ForecastView (5-Day Forecast)                   │    │
│  └────────────────────────────────────────────────────┘    │
└─────────────────────────────────────────────────────────────┘
              │                                    │
              ↓                                    ↓
┌──────────────────────────┐         ┌──────────────────────────┐
│   WeatherViewModel       │         │   LocationService        │
│   (Business Logic)       │         │   (GPS/Location)         │
│                          │         │                          │
│  @Published properties:  │         │  @Published location     │
│  • currentWeather        │         │  • authorizationStatus   │
│  • forecast              │         │                          │
│  • isLoading             │         │  CLLocationManager       │
│  • errorMessage          │         └──────────────────────────┘
│                          │
│  Methods:                │
│  • fetchWeather()        │
│  • refreshWeather()      │
│  • getBackgroundColors() │
└──────────────────────────┘
              │
              ↓
┌──────────────────────────┐
│    WeatherService        │
│    (API Layer)           │
│                          │
│  • fetchWeather(lat,lon) │
│  • fetchWeather(city)    │
│  • fetchForecast()       │
│                          │
│  URLSession + async/await│
└──────────────────────────┘
              │
              ↓
┌──────────────────────────┐
│   OpenWeatherMap API     │
│   (External Service)     │
│                          │
│  Endpoints:              │
│  • /weather              │
│  • /forecast             │
└──────────────────────────┘
              │
              ↓
┌──────────────────────────┐
│    Weather Models        │
│    (Data Structures)     │
│                          │
│  • WeatherResponse       │
│  • ForecastResponse      │
│  • MainWeather           │
│  • Wind, Clouds, etc     │
└──────────────────────────┘
```

---

## 📊 MVVM Pattern Breakdown

```
┌─────────────────────────────────────────────────────────────┐
│                           VIEW                              │
│                      (ContentView.swift)                    │
├─────────────────────────────────────────────────────────────┤
│  Responsibilities:                                          │
│  • Display UI elements                                      │
│  • Handle user interactions                                 │
│  • Bind to ViewModel properties                            │
│  • Update when ViewModel changes                           │
│                                                             │
│  SwiftUI Components:                                        │
│  • Text, Image, Button                                      │
│  • ScrollView, VStack, HStack                              │
│  • @StateObject, @Published bindings                       │
└─────────────────────────────────────────────────────────────┘
                            ↕️
                      Observes/Binds
                            ↕️
┌─────────────────────────────────────────────────────────────┐
│                        VIEWMODEL                            │
│                   (WeatherViewModel.swift)                  │
├─────────────────────────────────────────────────────────────┤
│  Responsibilities:                                          │
│  • Manage app state                                         │
│  • Process business logic                                   │
│  • Format data for View                                     │
│  • Coordinate with Services                                 │
│                                                             │
│  Key Features:                                              │
│  • @Published properties (reactive)                         │
│  • async functions for API calls                           │
│  • UI helper methods                                        │
│  • Caching logic                                            │
└─────────────────────────────────────────────────────────────┘
                            ↕️
                      Calls/Updates
                            ↕️
┌─────────────────────────────────────────────────────────────┐
│                          MODEL                              │
│                     (WeatherModels.swift)                   │
├─────────────────────────────────────────────────────────────┤
│  Responsibilities:                                          │
│  • Define data structures                                   │
│  • Implement Codable for JSON                              │
│  • No business logic                                        │
│  • Pure data representation                                 │
│                                                             │
│  Structures:                                                │
│  • WeatherResponse                                          │
│  • ForecastResponse                                         │
│  • Weather, MainWeather, Wind, etc                         │
└─────────────────────────────────────────────────────────────┘
```

---

## 🔄 Data Flow Sequence

### Scenario: User Opens App

```
1. App Launch
   WeatherNowApp.swift
        ↓
   Creates ContentView
        ↓
   ContentView appears
        ↓
   Initializes @StateObject viewModel
   Initializes @StateObject locationService
        ↓
   .onAppear triggers
        ↓
   viewModel.loadCachedWeather()
        ↓
   Display cached data (if exists)

2. Location Permission
   locationService initialized
        ↓
   CLLocationManager requests permission
        ↓
   User grants/denies permission
        ↓
   locationManagerDidChangeAuthorization
        ↓
   If granted: requestLocation()
        ↓
   didUpdateLocations fires
        ↓
   @Published location updates

3. Weather Fetch
   ContentView observes location change
        ↓
   .onChange(of: location) fires
        ↓
   Task { await fetchWeather(lat, lon) }
        ↓
   ViewModel sets isLoading = true
        ↓
   WeatherService.fetchWeather(lat, lon)
        ↓
   async URLSession.data(from: url)
        ↓
   JSON response received
        ↓
   JSONDecoder.decode(WeatherResponse.self)
        ↓
   ViewModel.currentWeather = response
        ↓
   @Published triggers view update
        ↓
   UI automatically refreshes
        ↓
   ViewModel sets isLoading = false
        ↓
   Cache data to UserDefaults
```

### Scenario: User Searches City

```
User taps search icon
        ↓
showingSearch = true
        ↓
.sheet(isPresented:) opens
        ↓
User enters city name
        ↓
User taps "Search"
        ↓
Task { await fetchWeather(city: name) }
        ↓
WeatherService.fetchWeather(city:)
        ↓
API returns weather data
        ↓
ViewModel updates currentWeather
        ↓
View updates automatically
        ↓
Sheet dismisses
        ↓
New weather displayed
```

### Scenario: Pull to Refresh

```
User pulls down on ScrollView
        ↓
.refreshable { } triggered
        ↓
await viewModel.refreshWeather()
        ↓
Fetch weather with current coordinates
        ↓
New data returned
        ↓
@Published properties update
        ↓
UI refreshes automatically
        ↓
Pull animation completes
```

---

## 🧩 Component Interaction Map

```
┌──────────────────────────────────────────────────────────────┐
│                     User Interactions                        │
└──────────────────────────────────────────────────────────────┘
    │          │          │          │          │
    ↓          ↓          ↓          ↓          ↓
Location   Search    Refresh   Pull-to-  Tap Card
  Icon      Icon      N/A      Refresh    (Future)
    │          │          │          │          │
    ↓          ↓          ↓          ↓          ↓
requestLoc showSearch  (auto)   refresh   navigate
    │          │          │          │          │
    ↓          ↓          ↓          ↓          ↓
LocationSvc ViewModel  ViewModel ViewModel  ViewModel
    │          │          │          │          │
    ↓          ↓          ↓          ↓          ↓
  GPS API    API Call   API Call  API Call   Detail View
    │          │          │          │          │
    ↓          ↓          ↓          ↓          ↓
Coordinates Weather   Weather   Weather    More Info
    │          │          │          │          │
    ↓          ↓          ↓          ↓          ↓
 Update UI  Update UI  Update UI Update UI  Update UI
```

---

## 🏗️ File Dependencies Graph

```
WeatherNowApp.swift
    └── imports Foundation, SwiftUI
    └── creates ContentView

ContentView.swift
    ├── imports SwiftUI, CoreLocation
    ├── uses WeatherViewModel
    ├── uses LocationService
    └── creates child components:
        ├── WeatherDetailCard
        └── DailyForecastCard

WeatherViewModel.swift
    ├── imports Foundation, CoreLocation, Combine
    ├── uses WeatherService
    ├── uses WeatherModels
    └── publishes state to ContentView

WeatherService.swift
    ├── imports Foundation, CoreLocation
    ├── uses URLSession
    └── decodes to WeatherModels

LocationService.swift
    ├── imports Foundation, CoreLocation, Combine
    ├── uses CLLocationManager
    └── publishes location to ContentView

WeatherModels.swift
    ├── imports Foundation
    └── defines Codable structs

Extensions.swift
    ├── imports Foundation, SwiftUI
    └── provides helper functions

Info.plist
    └── defines app permissions
```

---

## 🎯 Class Relationships

```
┌─────────────────────────────────────────────────────────────┐
│                    ObservableObject                         │
│                   (Protocol - Combine)                       │
└─────────────────────────────────────────────────────────────┘
                 ↗                              ↖
                /                                \
               /                                  \
┌──────────────────────┐              ┌──────────────────────┐
│  WeatherViewModel    │              │  LocationService     │
│  @Published vars     │              │  @Published location │
└──────────────────────┘              └──────────────────────┘
         uses ↓                                    uses ↓
┌──────────────────────┐              ┌──────────────────────┐
│  WeatherService      │              │ CLLocationManager    │
│  (Singleton)         │              │ (Apple Framework)    │
└──────────────────────┘              └──────────────────────┘
         uses ↓
┌──────────────────────┐
│  WeatherModels       │
│  (Structs - Codable) │
└──────────────────────┘
```

---

## 🔐 Permission Flow

```
App Launch
    ↓
Info.plist
    ↓
NSLocationWhenInUseUsageDescription
    ↓
LocationService.init()
    ↓
CLLocationManager created
    ↓
requestWhenInUseAuthorization()
    ↓
System Permission Dialog
    ↓
┌─────────────┬─────────────┐
│   Allow     │    Deny     │
└─────────────┴─────────────┘
      ↓              ↓
 .authorized    .denied
      ↓              ↓
requestLocation  Show Search
      ↓              Only
Get Coordinates
      ↓
Fetch Weather
```

---

## 🌐 API Integration Flow

```
ViewModel
    ↓
fetchWeather(lat, lon)
    ↓
WeatherService
    ↓
Construct URL with:
    • Base URL
    • Endpoint (/weather or /forecast)
    • Parameters (lat, lon, appid, units)
    ↓
async URLSession.data(from: url)
    ↓
Receive (Data, URLResponse)
    ↓
Check HTTPURLResponse.statusCode
    ↓
JSONDecoder.decode()
    ↓
    ┌──────────┴──────────┐
    │                     │
Success              Failure
    │                     │
Return Model     Throw Error
    │                     │
    └──────────┬──────────┘
               ↓
    Update ViewModel State
               ↓
    View Refreshes (Automatic)
```

---

## 💾 Caching Strategy

```
First Launch
    ↓
No Cache → Show Welcome
    ↓
User Allows Location
    ↓
Fetch Weather
    ↓
┌──────────────────────────┐
│ Save to UserDefaults:    │
│ • JSON encoded weather   │
│ • Last update timestamp  │
└──────────────────────────┘
    ↓
Next Launch
    ↓
loadCachedWeather()
    ↓
Show Cached Data Immediately
    ↓
Check if refresh needed
    ↓
If > 10 minutes old → Fetch New
    ↓
Update Cache
```

---

## 🎨 UI State Management

```
ViewModel State
    ↓
┌────────────────────────────────────────┐
│ @Published var isLoading: Bool         │
│ @Published var errorMessage: String?   │
│ @Published var currentWeather: Model?  │
└────────────────────────────────────────┘
    ↓ triggers
ContentView @StateObject
    ↓ observes
Body Re-renders
    ↓
┌─────────────┬──────────────┬───────────┐
│  Loading    │   Error      │  Success  │
│  State      │   State      │  State    │
├─────────────┼──────────────┼───────────┤
│ Progress    │ Error        │  Weather  │
│ View        │ Message      │  Display  │
└─────────────┴──────────────┴───────────┘
```

---

## 🔄 Reactive Updates

```
User Action → State Change → UI Update

Example: Location Update
┌──────────────────────────────────────────────┐
│ LocationService.location = newLocation       │
│ (@Published)                                 │
└──────────────────────────────────────────────┘
                    ↓ publishes
┌──────────────────────────────────────────────┐
│ ContentView observes via onChange            │
└──────────────────────────────────────────────┘
                    ↓ triggers
┌──────────────────────────────────────────────┐
│ Task { await viewModel.fetchWeather() }      │
└──────────────────────────────────────────────┘
                    ↓ updates
┌──────────────────────────────────────────────┐
│ viewModel.currentWeather = newData           │
│ (@Published)                                 │
└──────────────────────────────────────────────┘
                    ↓ publishes
┌──────────────────────────────────────────────┐
│ View automatically re-renders                │
└──────────────────────────────────────────────┘
```

---

## 🎯 This diagram helps you understand:

✅ How components connect
✅ Data flow direction
✅ MVVM pattern implementation
✅ Async operations
✅ State management
✅ Reactive updates
✅ Permission handling
✅ API integration
✅ Caching strategy

Perfect for explaining the architecture in interviews! 🚀
