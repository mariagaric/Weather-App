//
//  ContentView.swift
//  weatherapp
//
//  Created by Maria Garic on 2025-05-20.
//

import SwiftUI
import CoreLocation
import CoreLocationUI

struct ContentView: View {
    @State private var model = WeatherModel()
    @State private var locationManager = LocationManager()
    
    var body: some View {
        ZStack {
            MeshGradient(
                width: 2,
                height: 2,
                points: [[0, 0], [1, 0], [0, 1], [1, 1]],
                colors: [.purple, .blue, .blue, .purple]
            )
            .ignoresSafeArea()
            ScrollView {
                VStack {
                    Text(locationManager.address?.locality ?? "--")
                        .font(.title)
                        .fontWeight(.semibold)
                        .foregroundColor(.white)
                        .padding(.top, 5)
                    
                    if let weather = model.weatherData {
                        VStack {
                            Text("\(String(format: "%.0f", weather.current.temperature2m)) °C")
                                .font(.system(size: 45, weight: .light))
                                .foregroundColor(.white)
                            
                            Text("H: \(String(format: "%.0f", weather.daily.temperature2mMax.first ?? 0)) °  L: \(String(format: "%.0f", weather.daily.temperature2mMin.first ?? 0)) °")
                                .foregroundColor(.white)
                                .shadow(radius: 5)
                            
                                .padding(.bottom, 60)
                            
                            ForEach(0..<min(weather.daily.time.count, 7), id: \.self) { index in
                                HStack {
                                    Text(formatDate(weather.daily.time[index]))
                                        .font(.headline)
                                        .foregroundColor(.white)
                                    
                                    Spacer()
                                    
                                    Text("H: \(String(format: "%.0f", weather.daily.temperature2mMax[index]))°")
                                        .font(.headline)
                                        .foregroundColor(.red)
                                        .shadow(color: .black.opacity(0.8), radius: 1, x: 0, y: 0)

                                    Text("L: \(String(format: "%.0f", weather.daily.temperature2mMin[index]))°")
                                        .font(.headline)
                                        .foregroundColor(.cyan)
                                        .shadow(color: .black.opacity(0.8), radius: 1, x: 0, y: 0)

                                }
                                .padding(.horizontal)
                                .padding(.vertical, 9)
                            }
                        }
                    } else {
                        Text("Failed to fetch weather data")
                            .foregroundColor(.gray)
                    }
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                .padding()
            }
        }
        .onAppear {
            locationManager.onLocationUpdate = { location in
                Task {
                    await model.setCoordinates(
                        latitude: location.coordinate.latitude,
                        longitude: location.coordinate.longitude
                    )
                }
            }
            locationManager.requestLocation()
        }
    }
}

func formatDate(_ dateString: String) -> String {
    let inputFormatter = DateFormatter()
    inputFormatter.dateFormat = "yyyy-MM-dd"

    let outputFormatter = DateFormatter()
    outputFormatter.dateFormat = "EEE"

    if let date = inputFormatter.date(from: dateString) {
        return outputFormatter.string(from: date)
    }
    return "-"
}

#Preview {
    ContentView()
}

