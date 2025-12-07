//
//  WeatherViewModel.swift
//  WeatherNow
//
//  ViewModel implementing MVVM pattern
//

import Foundation
import CoreLocation
import Combine

@MainActor
class WeatherViewModel: ObservableObject {
    @Published var currentWeather: WeatherResponse?
    @Published var forecast: ForecastResponse?
    @Published var isLoading = false
    @Published var errorMessage: String?
    @Published var cityName: String = ""
    
    private let weatherService = WeatherService.shared
    private var cancellables = Set<AnyCancellable>()
    
    // Fetch weather by location
    func fetchWeather(latitude: Double, longitude: Double) async {
        isLoading = true
        errorMessage = nil
        
        do {
            let weather = try await weatherService.fetchWeather(latitude: latitude, longitude: longitude)
            currentWeather = weather
            cityName = weather.name
            
            // Also fetch forecast
            let forecastData = try await weatherService.fetchForecast(latitude: latitude, longitude: longitude)
            forecast = forecastData
            
            // Cache the data
            cacheWeatherData(weather)
        } catch {
            errorMessage = error.localizedDescription
        }
        
        isLoading = false
    }
    
    // Fetch weather by city name
    func fetchWeather(city: String) async {
        isLoading = true
        errorMessage = nil
        
        do {
            let weather = try await weatherService.fetchWeather(city: city)
            currentWeather = weather
            cityName = weather.name
            
            // Also fetch forecast
            let forecastData = try await weatherService.fetchForecast(
                latitude: weather.coord.lat,
                longitude: weather.coord.lon
            )
            forecast = forecastData
            
            // Cache the data
            cacheWeatherData(weather)
        } catch {
            errorMessage = error.localizedDescription
        }
        
        isLoading = false
    }
    
    // Refresh current weather
    func refreshWeather() async {
        guard let weather = currentWeather else { return }
        await fetchWeather(latitude: weather.coord.lat, longitude: weather.coord.lon)
    }
    
    // Get weather icon name based on condition
    func getWeatherIcon() -> String {
        guard let weather = currentWeather?.weather.first else { return "cloud.fill" }
        
        switch weather.main.lowercased() {
        case "clear":
            return "sun.max.fill"
        case "clouds":
            return "cloud.fill"
        case "rain":
            return "cloud.rain.fill"
        case "drizzle":
            return "cloud.drizzle.fill"
        case "thunderstorm":
            return "cloud.bolt.fill"
        case "snow":
            return "cloud.snow.fill"
        case "mist", "fog", "haze":
            return "cloud.fog.fill"
        default:
            return "cloud.fill"
        }
    }
    
    // Get background gradient colors based on weather
    func getBackgroundColors() -> [Color] {
        guard let weather = currentWeather?.weather.first else {
            return [Color.blue.opacity(0.6), Color.blue]
        }
        
        switch weather.main.lowercased() {
        case "clear":
            return [Color.orange.opacity(0.5), Color.yellow.opacity(0.8)]
        case "clouds":
            return [Color.gray.opacity(0.4), Color.gray.opacity(0.7)]
        case "rain", "drizzle":
            return [Color.blue.opacity(0.4), Color.blue.opacity(0.7)]
        case "thunderstorm":
            return [Color.purple.opacity(0.5), Color.gray.opacity(0.8)]
        case "snow":
            return [Color.white.opacity(0.5), Color.blue.opacity(0.3)]
        default:
            return [Color.blue.opacity(0.6), Color.blue]
        }
    }
    
    // Format temperature
    func formatTemperature(_ temp: Double) -> String {
        return String(format: "%.0f°", temp)
    }
    
    // Get daily forecast from hourly data
    func getDailyForecast() -> [DailyForecast] {
        guard let forecast = forecast else { return [] }
        
        var dailyForecasts: [DailyForecast] = []
        var groupedByDay: [String: [ForecastItem]] = [:]
        
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "yyyy-MM-dd"
        
        // Group forecast items by day
        for item in forecast.list {
            let date = Date(timeIntervalSince1970: TimeInterval(item.dt))
            let dayString = dateFormatter.string(from: date)
            
            if groupedByDay[dayString] == nil {
                groupedByDay[dayString] = []
            }
            groupedByDay[dayString]?.append(item)
        }
        
        // Create daily forecasts
        for (_, items) in groupedByDay.sorted(by: { $0.key < $1.key }).prefix(5) {
            guard let firstItem = items.first else { continue }
            
            let maxTemp = items.map { $0.main.tempMax }.max() ?? 0
            let minTemp = items.map { $0.main.tempMin }.min() ?? 0
            
            let daily = DailyForecast(
                date: Date(timeIntervalSince1970: TimeInterval(firstItem.dt)),
                maxTemp: maxTemp,
                minTemp: minTemp,
                weather: firstItem.weather.first ?? Weather(id: 0, main: "Clear", description: "", icon: "")
            )
            dailyForecasts.append(daily)
        }
        
        return dailyForecasts
    }
    
    // Cache weather data
    private func cacheWeatherData(_ weather: WeatherResponse) {
        if let encoded = try? JSONEncoder().encode(weather) {
            UserDefaults.standard.set(encoded, forKey: "cachedWeather")
        }
    }
    
    // Load cached weather data
    func loadCachedWeather() {
        if let data = UserDefaults.standard.data(forKey: "cachedWeather"),
           let weather = try? JSONDecoder().decode(WeatherResponse.self, from: data) {
            currentWeather = weather
            cityName = weather.name
        }
    }
}

// Helper struct for daily forecast
struct DailyForecast: Identifiable {
    let id = UUID()
    let date: Date
    let maxTemp: Double
    let minTemp: Double
    let weather: Weather
    
    var dayOfWeek: String {
        let formatter = DateFormatter()
        formatter.dateFormat = "EEE"
        return formatter.string(from: date)
    }
}

import SwiftUI

extension Color {
    static func fromWeatherCondition(_ condition: String) -> Color {
        switch condition.lowercased() {
        case "clear":
            return .yellow
        case "clouds":
            return .gray
        case "rain", "drizzle":
            return .blue
        case "thunderstorm":
            return .purple
        case "snow":
            return .white
        default:
            return .blue
        }
    }
}
