//
//  WeatherManager.swift
//  weatherapp
//
//  Created by Maria Garic on 2025-05-22.
//

import Foundation

struct WeatherData: Decodable {
    struct Current: Decodable {
        let temperature2m: Double
        let isDay: Int?
        let weatherCode: Int

        enum CodingKeys: String, CodingKey { 
            case temperature2m = "temperature_2m"
            case isDay = "is_day"
            case weatherCode = "weather_code"
        }
    }

    struct Hourly: Decodable {
        let temperature2m: [Double]
        let isDay: [Int]
        let time: [String]

        enum CodingKeys: String, CodingKey {
            case temperature2m = "temperature_2m"
            case isDay = "is_day"
            case time
        }
    }

    struct Daily: Decodable {
        let time: [String]
        let weatherCode: [Int]
        let temperature2mMax: [Double]
        let temperature2mMin: [Double]

        enum CodingKeys: String, CodingKey {
            case time
            case weatherCode = "weather_code"
            case temperature2mMax = "temperature_2m_max"
            case temperature2mMin = "temperature_2m_min"
        }
    }

    let current: Current
    let hourly: Hourly
    let daily: Daily
}
