//
//  Weather.swift
//  ProjectWeather
//
//  Created by Ангелина Голубовская on 4.08.25.
//

import Foundation

struct CurrentWeatherResponse: Codable {
    let main: Main
    let wind: Wind
    let name: String
    let weather: [WeatherInfo]
    
    struct Main: Codable {
        let temp: Double
        let humidity: Int
        let pressure: Int
    }
    
    struct Wind: Codable {
        let speed: Double
    }
    
    struct WeatherInfo: Codable {
        let main: String
        let description: String
        let icon: String
    }
}

struct WeatherUI {
    let temperature: String
    let cityName: String
    let description: String
    let humidity: String
    let pressure: String
    let windSpeed: String
    let iconName: String
}

struct HourlyWeatherUI {
    let time: String
    let temperature: String
    let iconName: String
}
