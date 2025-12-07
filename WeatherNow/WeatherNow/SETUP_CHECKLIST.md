# WeatherNow - Setup Checklist

## ✅ Step-by-Step Setup Guide

### Before You Start
- [ ] Mac with macOS Ventura or later
- [ ] Xcode 15.0+ installed
- [ ] Apple Developer account (free tier is fine)
- [ ] Internet connection

---

## Part 1: Get Your API Key (5 minutes)

- [ ] Go to https://openweathermap.org/api
- [ ] Click "Sign Up" button
- [ ] Fill in:
  - [ ] Email address
  - [ ] Username
  - [ ] Password
- [ ] Verify your email
- [ ] Log in to your account
- [ ] Navigate to "API keys" section
- [ ] Copy your default API key
- [ ] Save it somewhere (you'll need it in Step 4)

**Note**: New API keys take 10-15 minutes to activate. Don't worry if you get errors initially!

---

## Part 2: Create Xcode Project (3 minutes)

- [ ] Launch Xcode
- [ ] Click "Create New Project" or File → New → Project
- [ ] Select "iOS" tab
- [ ] Choose "App" template
- [ ] Click "Next"
- [ ] Fill in project details:
  - [ ] Product Name: **WeatherNow**
  - [ ] Team: Select your team (or add account)
  - [ ] Organization Identifier: **com.yourname.weathernow**
  - [ ] Interface: **SwiftUI**
  - [ ] Language: **Swift**
  - [ ] Storage: **None**
  - [ ] Include Tests: **Unchecked** (for simplicity)
- [ ] Click "Next"
- [ ] Choose save location
- [ ] Click "Create"

---

## Part 3: Add Project Files (5 minutes)

### Option A: Manual File Addition (Recommended for Learning)

1. **Create Folder Structure**
   - [ ] Right-click "WeatherNow" in project navigator
   - [ ] Select "New Group"
   - [ ] Create these groups:
     - [ ] Models
     - [ ] ViewModels
     - [ ] Views
     - [ ] Services
     - [ ] Utilities

2. **Add Files to Each Folder**
   
   **Models folder:**
   - [ ] Right-click "Models" → New File → Swift File
   - [ ] Name it "WeatherModels.swift"
   - [ ] Copy content from provided WeatherModels.swift file
   
   **ViewModels folder:**
   - [ ] Right-click "ViewModels" → New File → Swift File
   - [ ] Name it "WeatherViewModel.swift"
   - [ ] Copy content from provided WeatherViewModel.swift file
   
   **Views folder:**
   - [ ] Delete default ContentView.swift from root
   - [ ] Right-click "Views" → New File → SwiftUI View
   - [ ] Name it "ContentView.swift"
   - [ ] Copy content from provided ContentView.swift file
   
   **Services folder:**
   - [ ] Right-click "Services" → New File → Swift File
   - [ ] Name it "WeatherService.swift"
   - [ ] Copy content from provided WeatherService.swift file
   - [ ] Create another: "LocationService.swift"
   - [ ] Copy content from provided LocationService.swift file
   
   **Utilities folder:**
   - [ ] Right-click "Utilities" → New File → Swift File
   - [ ] Name it "Extensions.swift"
   - [ ] Copy content from provided Extensions.swift file

3. **Update Main App File**
   - [ ] Open "WeatherNowApp.swift" in root
   - [ ] Replace content with provided WeatherNowApp.swift file

### Option B: Drag and Drop
- [ ] Open Finder
- [ ] Navigate to provided WeatherNow folder
- [ ] Drag all folders into Xcode project navigator
- [ ] Ensure "Copy items if needed" is checked
- [ ] Click "Finish"

---

## Part 4: Configure API Key (1 minute)

- [ ] Open **Services/WeatherService.swift**
- [ ] Find line 17: `private let apiKey = "YOUR_API_KEY_HERE"`
- [ ] Replace **YOUR_API_KEY_HERE** with your actual API key
- [ ] Keep the quotes: `private let apiKey = "abc123yourkey"`
- [ ] Save file (⌘S)

**Example:**
```swift
private let apiKey = "a1b2c3d4e5f6g7h8i9j0"  // Your actual key here
```

---

## Part 5: Set Location Permissions (2 minutes)

### Method 1: Edit Info.plist Directly
- [ ] Open "Info.plist" file
- [ ] Right-click in the editor area
- [ ] Select "Add Row"
- [ ] In the dropdown, type: "Privacy - Location When In Use Usage Description"
- [ ] Set value to: "WeatherNow needs your location to provide accurate weather information for your area"

### Method 2: Edit as Source Code
- [ ] Right-click "Info.plist"
- [ ] Select "Open As" → "Source Code"
- [ ] Add before `</dict>`:
```xml
<key>NSLocationWhenInUseUsageDescription</key>
<string>WeatherNow needs your location to provide accurate weather information for your area</string>
```

---

## Part 6: Build and Test (2 minutes)

### Configure Build Settings
- [ ] Click on "WeatherNow" project in navigator (blue icon at top)
- [ ] Select "WeatherNow" target
- [ ] Under "General" tab:
  - [ ] Set "Minimum Deployments" to iOS **16.0**
  - [ ] Set "Supported Destinations" to **iPhone**

### Choose Simulator
- [ ] At the top of Xcode, click the device dropdown
- [ ] Select a simulator (recommended: iPhone 15 Pro)
- [ ] Or connect a real iPhone via USB

### Build the Project
- [ ] Press **⌘B** or click the build button (hammer icon)
- [ ] Wait for build to complete
- [ ] Check for any red error messages
- [ ] Fix any issues (usually import problems or missing files)

### Run the App
- [ ] Press **⌘R** or click the play button (▶)
- [ ] Wait for simulator to launch
- [ ] App should open automatically

---

## Part 7: Test Core Features (3 minutes)

### First Launch
- [ ] App displays welcome screen
- [ ] Tap "Get Current Location" button
- [ ] Permission dialog appears
- [ ] Tap "Allow While Using App"

### Location-Based Weather
- [ ] Weather data loads (give it 5-10 seconds)
- [ ] Current location name appears at top
- [ ] Temperature displays in Celsius
- [ ] Weather icon matches conditions
- [ ] Background color changes based on weather

### Search Feature
- [ ] Tap search icon (top right)
- [ ] Enter a city name (e.g., "London")
- [ ] Tap "Search"
- [ ] Weather for that city loads
- [ ] City name updates at top

### Refresh Feature
- [ ] Pull down from top of weather display
- [ ] Loading indicator appears
- [ ] Weather data refreshes

### Forecast View
- [ ] Scroll down to see 5-day forecast
- [ ] Scroll horizontally through forecast cards
- [ ] Each day shows high/low temps

---

## Part 8: Verify Everything Works (2 minutes)

### Data Display Checklist
- [ ] Current temperature shows
- [ ] Weather description displays
- [ ] High/low temps visible
- [ ] Feels like temperature shows
- [ ] Humidity percentage displays
- [ ] Wind speed shows
- [ ] Visibility information present
- [ ] 5-day forecast appears

### UI/Animation Checklist
- [ ] Background gradient displays
- [ ] Background changes with weather type
- [ ] Weather icon animates
- [ ] Pull-to-refresh works smoothly
- [ ] Search sheet opens/closes
- [ ] Forecast cards scroll horizontally
- [ ] No UI glitches or overlaps

### Error Handling Checklist
- [ ] Try airplane mode → Should show cached data
- [ ] Search invalid city → Should show error message
- [ ] Deny location → Should still allow search

---

## 🎉 Success Indicators

You've successfully set up WeatherNow if:
- ✅ App launches without crashes
- ✅ Location permission requested
- ✅ Weather data loads and displays
- ✅ Search works for different cities
- ✅ Pull-to-refresh updates data
- ✅ Background colors change with weather
- ✅ 5-day forecast displays

---

## 🐛 Troubleshooting

### Build Errors

**"Cannot find type 'WeatherResponse'"**
- [ ] Ensure WeatherModels.swift is in project
- [ ] Check file is added to target (right side panel)
- [ ] Clean build folder: Shift+⌘K

**"No such module 'CoreLocation'"**
- [ ] Should auto-import, but if not:
- [ ] Go to target → "Frameworks, Libraries, and Embedded Content"
- [ ] Click "+" and add CoreLocation.framework

**"Missing Info.plist key"**
- [ ] Verify location permission is in Info.plist
- [ ] Check for typos in key name

### Runtime Errors

**"Invalid API key"**
- [ ] Wait 10-15 minutes after creating key
- [ ] Check key is copied correctly (no extra spaces)
- [ ] Verify key is activated in OpenWeatherMap dashboard

**"Location not updating"**
- [ ] Settings → Privacy → Location Services → ON
- [ ] Settings → Privacy → Location Services → WeatherNow → "While Using"
- [ ] Try on real device instead of simulator

**"No weather data"**
- [ ] Check internet connection
- [ ] Verify API key is correct
- [ ] Check OpenWeatherMap API status
- [ ] Look at console logs in Xcode for specific error

**"Cached data not showing"**
- [ ] First launch won't have cached data
- [ ] Load weather once, then test airplane mode

---

## 📱 Testing on Real Device

### Why Test on Device?
- More accurate location
- Real-world performance
- Actual user experience
- Battery usage testing

### How to Test on Device
- [ ] Connect iPhone via USB cable
- [ ] Trust computer if prompted
- [ ] Select your iPhone in device dropdown
- [ ] May need to enable Developer Mode:
  - [ ] Settings → Privacy & Security → Developer Mode → ON
- [ ] Press ⌘R to run
- [ ] App installs and launches on phone

---

## 🎓 Next Steps

After successful setup:

**Customize**
- [ ] Change background colors
- [ ] Modify UI layouts
- [ ] Add more weather details
- [ ] Create custom animations

**Enhance**
- [ ] Add temperature unit toggle (C/F)
- [ ] Implement favorite locations
- [ ] Add weather alerts
- [ ] Create widgets

**Learn**
- [ ] Study the MVVM pattern
- [ ] Understand async/await
- [ ] Explore SwiftUI modifiers
- [ ] Read Apple documentation

**Share**
- [ ] Take screenshots
- [ ] Add to portfolio
- [ ] Share on GitHub
- [ ] Demo to friends

---

## 📚 Reference Files

Keep these handy:
- **README.md** - Complete documentation
- **QUICKSTART.md** - 5-minute setup guide
- **PROJECT_DOCUMENTATION.md** - Technical deep dive
- **ASSETS_GUIDE.md** - Icon and design resources

---

## ✨ Pro Tips

1. **Start Simple**: Get basic version working first
2. **Test Often**: Run after each major change
3. **Read Errors**: Xcode errors are usually helpful
4. **Use Debugger**: Set breakpoints to understand flow
5. **Check Console**: Logs show what's happening
6. **Real Device**: Always test on actual iPhone
7. **Ask for Help**: Apple developer forums are helpful
8. **Have Fun**: Experiment and learn!

---

## 🎯 Completion Checklist

Mark these off as you go:
- [ ] API key obtained and working
- [ ] Xcode project created
- [ ] All files added to project
- [ ] Location permissions set
- [ ] App builds successfully
- [ ] App runs on simulator
- [ ] Weather data loads
- [ ] All features tested
- [ ] No errors or crashes
- [ ] Tested on real device (optional)

**Congratulations!** 🎉

You've built a professional iOS weather app from scratch!

---

**Time Estimate**: 20-30 minutes total
**Difficulty**: Beginner-Intermediate
**Required Knowledge**: Basic Swift (helpful but not required)

Need help? Check the troubleshooting section or README.md for detailed explanations!
