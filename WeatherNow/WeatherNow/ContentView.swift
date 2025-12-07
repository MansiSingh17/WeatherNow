//
//  ContentView.swift
//  WeatherNow
//
//  Main view with dynamic UI and animations
//

import SwiftUI
import CoreLocation

struct ContentView: View {
    @StateObject private var viewModel = WeatherViewModel()
    @StateObject private var locationService = LocationService()
    @State private var showingSearch = false
    @State private var searchCity = ""
    
    var body: some View {
        ZStack {
            // Dynamic background gradient
            LinearGradient(
                gradient: Gradient(colors: viewModel.getBackgroundColors()),
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()
            .animation(.easeInOut(duration: 1.0), value: viewModel.currentWeather?.weather.first?.main)
            
            ScrollView {
                VStack(spacing: 0) {
                    // Header with location and search
                    headerView
                    
                    if viewModel.isLoading {
                        loadingView
                    } else if let error = viewModel.errorMessage {
                        errorView(error)
                    } else if viewModel.currentWeather != nil {
                        weatherContentView
                    } else {
                        welcomeView
                    }
                }
            }
            .refreshable {
                await viewModel.refreshWeather()
            }
        }
        .sheet(isPresented: $showingSearch) {
            searchView
        }
        .onAppear {
            viewModel.loadCachedWeather()
        }
        .onChange(of: locationService.location) { _, newLocation in
            if let location = newLocation {
                Task {
                    await viewModel.fetchWeather(
                        latitude: location.coordinate.latitude,
                        longitude: location.coordinate.longitude
                    )
                }
            }
        }
    }
    
    // MARK: - Header View
    private var headerView: some View {
        HStack {
            Button(action: {
                locationService.requestLocation()
            }) {
                Image(systemName: "location.circle.fill")
                    .font(.title2)
                    .foregroundColor(.white)
            }
            
            Spacer()
            
            Text(viewModel.cityName.isEmpty ? "Weather Now" : viewModel.cityName)
                .font(.title2)
                .fontWeight(.semibold)
                .foregroundColor(.white)
            
            Spacer()
            
            Button(action: {
                showingSearch = true
            }) {
                Image(systemName: "magnifyingglass.circle.fill")
                    .font(.title2)
                    .foregroundColor(.white)
            }
        }
        .padding()
    }
    
    // MARK: - Loading View
    private var loadingView: some View {
        VStack(spacing: 20) {
            ProgressView()
                .scaleEffect(1.5)
                .tint(.white)
            
            Text("Loading weather data...")
                .foregroundColor(.white)
                .font(.headline)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .padding(.top, 100)
    }
    
    // MARK: - Error View
    private func errorView(_ message: String) -> some View {
        VStack(spacing: 20) {
            Image(systemName: "exclamationmark.triangle.fill")
                .font(.system(size: 60))
                .foregroundColor(.white.opacity(0.8))
            
            Text("Oops!")
                .font(.title)
                .fontWeight(.bold)
                .foregroundColor(.white)
            
            Text(message)
                .foregroundColor(.white.opacity(0.9))
                .multilineTextAlignment(.center)
                .padding(.horizontal)
            
            Button(action: {
                locationService.requestLocation()
            }) {
                Text("Try Again")
                    .fontWeight(.semibold)
                    .foregroundColor(.white)
                    .padding()
                    .background(Color.white.opacity(0.3))
                    .cornerRadius(10)
            }
        }
        .padding(.top, 100)
    }
    
    // MARK: - Welcome View
    private var welcomeView: some View {
        VStack(spacing: 30) {
            Image(systemName: "cloud.sun.fill")
                .font(.system(size: 100))
                .foregroundColor(.white)
                .padding(.top, 100)
            
            Text("Welcome to WeatherNow")
                .font(.title)
                .fontWeight(.bold)
                .foregroundColor(.white)
            
            Text("Allow location access to see weather for your area")
                .foregroundColor(.white.opacity(0.9))
                .multilineTextAlignment(.center)
                .padding(.horizontal, 40)
            
            Button(action: {
                locationService.requestLocation()
            }) {
                HStack {
                    Image(systemName: "location.fill")
                    Text("Get Current Location")
                }
                .fontWeight(.semibold)
                .foregroundColor(.white)
                .padding()
                .background(Color.white.opacity(0.3))
                .cornerRadius(15)
            }
            
            Text("or")
                .foregroundColor(.white.opacity(0.7))
            
            Button(action: {
                showingSearch = true
            }) {
                HStack {
                    Image(systemName: "magnifyingglass")
                    Text("Search for a City")
                }
                .fontWeight(.semibold)
                .foregroundColor(.white)
                .padding()
                .background(Color.white.opacity(0.3))
                .cornerRadius(15)
            }
        }
    }
    
    // MARK: - Weather Content View
    private var weatherContentView: some View {
        VStack(spacing: 30) {
            currentWeatherView
            weatherDetailsView
            forecastView
        }
        .padding(.top, 20)
    }
    
    // MARK: - Current Weather View
    private var currentWeatherView: some View {
        VStack(spacing: 20) {
            Image(systemName: viewModel.getWeatherIcon())
                .font(.system(size: 100))
                .foregroundColor(.white)
                .shadow(radius: 10)
                .transition(.scale.combined(with: .opacity))
            
            if let weather = viewModel.currentWeather {
                Text(viewModel.formatTemperature(weather.main.temp))
                    .font(.system(size: 70, weight: .thin))
                    .foregroundColor(.white)
                
                Text(weather.weather.first?.description.capitalized ?? "")
                    .font(.title2)
                    .foregroundColor(.white.opacity(0.9))
                
                HStack(spacing: 20) {
                    Text("H: \(viewModel.formatTemperature(weather.main.tempMax))")
                    Text("L: \(viewModel.formatTemperature(weather.main.tempMin))")
                }
                .font(.title3)
                .foregroundColor(.white.opacity(0.8))
            }
        }
        .padding(.vertical)
    }
    
    // MARK: - Weather Details View
    private var weatherDetailsView: some View {
        VStack(spacing: 20) {
            if let weather = viewModel.currentWeather {
                HStack(spacing: 20) {
                    WeatherDetailCard(
                        icon: "thermometer",
                        title: "Feels Like",
                        value: viewModel.formatTemperature(weather.main.feelsLike)
                    )
                    
                    WeatherDetailCard(
                        icon: "humidity.fill",
                        title: "Humidity",
                        value: "\(weather.main.humidity)%"
                    )
                }
                
                HStack(spacing: 20) {
                    WeatherDetailCard(
                        icon: "wind",
                        title: "Wind Speed",
                        value: String(format: "%.1f m/s", weather.wind.speed)
                    )
                    
                    WeatherDetailCard(
                        icon: "eye.fill",
                        title: "Visibility",
                        value: String(format: "%.1f km", Double(weather.visibility) / 1000)
                    )
                }
            }
        }
        .padding(.horizontal)
    }
    
    // MARK: - Forecast View
    private var forecastView: some View {
        VStack(alignment: .leading, spacing: 15) {
            Text("5-Day Forecast")
                .font(.title2)
                .fontWeight(.semibold)
                .foregroundColor(.white)
                .padding(.horizontal)
            
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 15) {
                    ForEach(viewModel.getDailyForecast()) { daily in
                        DailyForecastCard(forecast: daily)
                    }
                }
                .padding(.horizontal)
            }
        }
        .padding(.vertical)
    }
    
    // MARK: - Search View
    private var searchView: some View {
        NavigationView {
            VStack {
                TextField("Enter city name", text: $searchCity)
                    .textFieldStyle(RoundedBorderTextFieldStyle())
                    .padding()
                
                Button(action: {
                    Task {
                        await viewModel.fetchWeather(city: searchCity)
                        showingSearch = false
                        searchCity = ""
                    }
                }) {
                    Text("Search")
                        .fontWeight(.semibold)
                        .foregroundColor(.white)
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.blue)
                        .cornerRadius(10)
                }
                .padding(.horizontal)
                .disabled(searchCity.isEmpty)
                
                Spacer()
            }
            .navigationTitle("Search City")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Cancel") {
                        showingSearch = false
                        searchCity = ""
                    }
                }
            }
        }
    }
}

// MARK: - Weather Detail Card
struct WeatherDetailCard: View {
    let icon: String
    let title: String
    let value: String
    
    var body: some View {
        VStack(spacing: 10) {
            Image(systemName: icon)
                .font(.title2)
                .foregroundColor(.white)
            
            Text(title)
                .font(.caption)
                .foregroundColor(.white.opacity(0.8))
            
            Text(value)
                .font(.headline)
                .foregroundColor(.white)
        }
        .frame(maxWidth: .infinity)
        .padding()
        .background(Color.white.opacity(0.2))
        .cornerRadius(15)
    }
}

// MARK: - Daily Forecast Card
struct DailyForecastCard: View {
    let forecast: DailyForecast
    
    var body: some View {
        VStack(spacing: 10) {
            Text(forecast.dayOfWeek)
                .font(.headline)
                .foregroundColor(.white)
            
            Image(systemName: weatherIcon)
                .font(.title)
                .foregroundColor(.white)
            
            HStack(spacing: 5) {
                Text(formatTemp(forecast.maxTemp))
                    .foregroundColor(.white)
                    .fontWeight(.semibold)
                
                Text(formatTemp(forecast.minTemp))
                    .foregroundColor(.white.opacity(0.7))
            }
            .font(.subheadline)
        }
        .frame(width: 100)
        .padding()
        .background(Color.white.opacity(0.2))
        .cornerRadius(15)
    }
    
    private var weatherIcon: String {
        switch forecast.weather.main.lowercased() {
        case "clear":
            return "sun.max.fill"
        case "clouds":
            return "cloud.fill"
        case "rain":
            return "cloud.rain.fill"
        case "snow":
            return "cloud.snow.fill"
        default:
            return "cloud.fill"
        }
    }
    
    private func formatTemp(_ temp: Double) -> String {
        return String(format: "%.0f°", temp)
    }
}

#Preview {
    ContentView()
}
