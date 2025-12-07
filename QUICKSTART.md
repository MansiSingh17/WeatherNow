# Quick Start Guide - WeatherNow

## 🚀 Get Up and Running in 5 Minutes

### 1️⃣ Get Your API Key (2 minutes)
1. Go to https://openweathermap.org/api
2. Click "Sign Up" (top right)
3. Create a free account
4. Go to "API Keys" in your dashboard
5. Copy your default API key

### 2️⃣ Create Xcode Project (1 minute)
1. Open Xcode
2. File → New → Project
3. Choose "iOS" → "App"
4. Settings:
   - Name: **WeatherNow**
   - Interface: **SwiftUI**
   - Language: **Swift**
5. Click "Next" and save

### 3️⃣ Add All Files (1 minute)
Copy the entire WeatherNow folder structure into your Xcode project:
- WeatherNowApp.swift
- Models folder (with WeatherModels.swift)
- ViewModels folder (with WeatherViewModel.swift)
- Views folder (with ContentView.swift)
- Services folder (with both service files)

### 4️⃣ Configure (30 seconds)
**Open WeatherService.swift:**
```swift
private let apiKey = "YOUR_API_KEY_HERE" // ← Paste your API key here
```

**Open Info.plist and add:**
```xml
<key>NSLocationWhenInUseUsageDescription</key>
<string>WeatherNow needs your location to provide accurate weather information</string>
```

### 5️⃣ Run! (30 seconds)
1. Select iPhone simulator (iPhone 14 or newer)
2. Press ⌘R or click the play button
3. Allow location access when prompted
4. See your local weather!

## 📱 Testing the App

### Test Location Features:
1. **Current Location**: Click the location icon (top left)
2. **Search**: Click the search icon (top right), enter "London" or "New York"
3. **Refresh**: Pull down from the top of the screen
4. **Forecast**: Scroll horizontally through the 5-day forecast

### Expected Behavior:
- Background changes color based on weather (sunny = yellow/orange, rainy = blue)
- Weather icon matches current conditions
- Temperature displays in Celsius
- Location name shows at the top

## ⚠️ Common Issues

**"API key invalid"**
→ Wait 10 minutes after creating your key (API activation time)

**Location not working**
→ Settings → Privacy & Security → Location Services → Enable for your device

**Build failed**
→ Check deployment target is iOS 16.0+
→ Clean build folder (Shift + Command + K)

**No data showing**
→ Check internet connection
→ Verify API key is pasted correctly (no extra spaces)

## 🎨 Customization Ideas

Want to make it your own? Try:
- Change temperature to Fahrenheit in WeatherService.swift (units=imperial)
- Modify background colors in WeatherViewModel.getBackgroundColors()
- Add more weather details (pressure, UV index)
- Change the app icon colors

## 📦 What's Included

✅ Real-time weather data
✅ 5-day forecast
✅ Automatic location detection
✅ City search
✅ Pull to refresh
✅ Offline caching
✅ Dynamic backgrounds
✅ Smooth animations

## 🎯 Next Steps

Once you have it running:
1. Try different cities (Tokyo, Paris, Mumbai)
2. Test in airplane mode (caching should work)
3. Explore the code structure (MVVM pattern)
4. Read the full README.md for detailed explanations

**Need help?** Check the Troubleshooting section in README.md

---

Happy coding! 🌤️
