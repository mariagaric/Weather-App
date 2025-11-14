//
//  WeatherModel.swift
//  weatherapp
//
//  Created by Maria Garic on 2025-05-26.
//
import Foundation
import Observation

@Observable
class WeatherModel {
    
    var isLoading = false
    var weatherData: WeatherData?
    
    func setCoordinates(latitude: Double, longitude: Double) async {
        let url = "\("https://api.open-meteo.com/v1/forecast")?latitude=\(latitude)&longitude=\(longitude)&current=temperature_2m,is_day,weather_code&hourly=temperature_2m,is_day&daily=weather_code,temperature_2m_max,temperature_2m_min&timezone=auto&forecast_hours=24"
        await fetchWeather(url: url)
    }
    
    func fetchWeather(url: String) async {
        guard let apiUrl = URL(string: url) else { return }
        isLoading = true
        
        do {
            let (data, _) = try await URLSession.shared.data(from: apiUrl)
            let decodedData = try JSONDecoder().decode(WeatherData.self, from: data)
            self.weatherData = decodedData
        } catch {
            print("Failed to load weather data: \(error)")
        }
        
        isLoading = false
    }
}
