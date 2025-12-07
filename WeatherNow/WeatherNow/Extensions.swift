//
//  Extensions.swift
//  WeatherNow
//
//  Useful extensions for the app
//

import Foundation
import SwiftUI
import Combine 

// MARK: - Date Extensions
extension Date {
    func formattedTime() -> String {
        let formatter = DateFormatter()
        formatter.timeStyle = .short
        return formatter.string(from: self)
    }
    
    func formattedDate() -> String {
        let formatter = DateFormatter()
        formatter.dateStyle = .medium
        return formatter.string(from: self)
    }
    
    func dayOfWeek() -> String {
        let formatter = DateFormatter()
        formatter.dateFormat = "EEEE"
        return formatter.string(from: self)
    }
}

// MARK: - Double Extensions
extension Double {
    func toCelsius() -> String {
        return String(format: "%.1f°C", self)
    }
    
    func toFahrenheit() -> String {
        let fahrenheit = (self * 9/5) + 32
        return String(format: "%.1f°F", fahrenheit)
    }
    
    func rounded(toPlaces places: Int) -> Double {
        let divisor = pow(10.0, Double(places))
        return (self * divisor).rounded() / divisor
    }
}

// MARK: - String Extensions
extension String {
    var capitalizingFirstLetter: String {
        return prefix(1).capitalized + dropFirst()
    }
    
    func localized() -> String {
        return NSLocalizedString(self, comment: "")
    }
}

// MARK: - View Extensions
extension View {
    func cardStyle() -> some View {
        self
            .padding()
            .background(Color.white.opacity(0.2))
            .cornerRadius(15)
            .shadow(color: Color.black.opacity(0.1), radius: 5, x: 0, y: 2)
    }
    
    func glassEffect() -> some View {
        self
            .background(.ultraThinMaterial)
            .cornerRadius(15)
    }
}

// MARK: - Color Extensions
extension Color {
    static let weatherBackground = Color(red: 0.4, green: 0.7, blue: 1.0)
    
    static func weatherColor(for condition: String) -> Color {
        switch condition.lowercased() {
        case "clear":
            return Color.yellow
        case "clouds":
            return Color.gray
        case "rain", "drizzle":
            return Color.blue
        case "thunderstorm":
            return Color.purple
        case "snow":
            return Color.white.opacity(0.9)
        case "mist", "fog":
            return Color.gray.opacity(0.7)
        default:
            return Color.blue
        }
    }
}

// MARK: - Int Extensions
extension Int {
    func toDate() -> Date {
        return Date(timeIntervalSince1970: TimeInterval(self))
    }
    
    func toTimeString() -> String {
        let date = Date(timeIntervalSince1970: TimeInterval(self))
        let formatter = DateFormatter()
        formatter.timeStyle = .short
        return formatter.string(from: date)
    }
}

// MARK: - Weather Condition Helpers
enum WeatherCondition: String {
    case clear = "Clear"
    case clouds = "Clouds"
    case rain = "Rain"
    case drizzle = "Drizzle"
    case thunderstorm = "Thunderstorm"
    case snow = "Snow"
    case mist = "Mist"
    case fog = "Fog"
    case haze = "Haze"
    
    var icon: String {
        switch self {
        case .clear:
            return "sun.max.fill"
        case .clouds:
            return "cloud.fill"
        case .rain:
            return "cloud.rain.fill"
        case .drizzle:
            return "cloud.drizzle.fill"
        case .thunderstorm:
            return "cloud.bolt.rain.fill"
        case .snow:
            return "cloud.snow.fill"
        case .mist, .fog, .haze:
            return "cloud.fog.fill"
        }
    }
    
    var description: String {
        switch self {
        case .clear:
            return "Clear skies ahead"
        case .clouds:
            return "Partly cloudy"
        case .rain:
            return "Rainy weather"
        case .drizzle:
            return "Light drizzle"
        case .thunderstorm:
            return "Thunderstorms expected"
        case .snow:
            return "Snowy conditions"
        case .mist, .fog:
            return "Misty atmosphere"
        case .haze:
            return "Hazy conditions"
        }
    }
    
    var colors: [Color] {
        switch self {
        case .clear:
            return [Color.orange.opacity(0.6), Color.yellow.opacity(0.8)]
        case .clouds:
            return [Color.gray.opacity(0.5), Color.gray.opacity(0.7)]
        case .rain, .drizzle:
            return [Color.blue.opacity(0.5), Color.blue.opacity(0.8)]
        case .thunderstorm:
            return [Color.purple.opacity(0.6), Color.gray.opacity(0.9)]
        case .snow:
            return [Color.white.opacity(0.6), Color.blue.opacity(0.4)]
        case .mist, .fog, .haze:
            return [Color.gray.opacity(0.3), Color.gray.opacity(0.6)]
        }
    }
}

// MARK: - Network Reachability Helper
class NetworkMonitor: ObservableObject {
    @Published var isConnected = true
    
    init() {
        // Simple check - in production you'd use Network framework
        checkConnection()
    }
    
    func checkConnection() {
        // Simplified version - implement proper network monitoring in production
        let url = URL(string: "https://www.apple.com")!
        let task = URLSession.shared.dataTask(with: url) { _, response, _ in
            DispatchQueue.main.async {
                self.isConnected = (response as? HTTPURLResponse)?.statusCode == 200
            }
        }
        task.resume()
    }
}

// MARK: - UserDefaults Extension for Weather Caching
extension UserDefaults {
    private enum Keys {
        static let lastWeatherUpdate = "lastWeatherUpdate"
        static let cachedWeather = "cachedWeather"
        static let favoriteLocations = "favoriteLocations"
        static let temperatureUnit = "temperatureUnit"
    }
    
    var lastWeatherUpdate: Date? {
        get { object(forKey: Keys.lastWeatherUpdate) as? Date }
        set { set(newValue, forKey: Keys.lastWeatherUpdate) }
    }
    
    var temperatureUnit: String {
        get { string(forKey: Keys.temperatureUnit) ?? "celsius" }
        set { set(newValue, forKey: Keys.temperatureUnit) }
    }
    
    func shouldRefreshWeather() -> Bool {
        guard let lastUpdate = lastWeatherUpdate else { return true }
        let timeSinceUpdate = Date().timeIntervalSince(lastUpdate)
        return timeSinceUpdate > 600 // 10 minutes
    }
}
