//
//  API.swift
//  ProjectWeather
//
//  Created by Ангелина Голубовская on 4.08.25.
//

import Foundation

//final class APIManager {
//    private let apiKey = "37fddde41202ef675f20de50e7273f8c"
//    
//    func loadWeather(city: String = "London", completion: @escaping (Result<Weather?, Error>) -> Void) {
//        guard let url = URL(string: "https://api.openweathermap.org/data/2.5/weather?q=\(city),us&mode=json&appid=\(apiKey)&units=metric") else {return }
//    
//        let session = URLSession.shared.dataTask(with: URLRequest(url: url)) {data, response, error in
//            if let error {
//                completion(.failure(error))
//            } else if let data,
//                      let weather = try? JSONDecoder().decode(Weather.self, from: data) {
//                completion(.success(weather))
//            }
//            
//
//        }
//    session.resume()
//    }
//}
final class APIManager {
private let apiKey = "37fddde41202ef675f20de50e7273f8c"
    
    func loadWeather(city: String = "London", completion: @escaping (Result<WeatherUI, Error>) -> Void) {
        guard let url = URL(string: "https://api.openweathermap.org/data/2.5/weather?q=\(city)&appid=\(apiKey)&units=metric&lang=ru") else {
            completion(.failure(NSError(domain: "Invalid URL", code: 0)))
            return
        }
        
        let session = URLSession.shared.dataTask(with: url) { data, response, error in
            if let error = error {
                completion(.failure(error))
                return
            }
            guard let data = data else {
                completion(.failure(NSError(domain: "No data", code: 0)))
                return
            }
            do {
                let weatherResponse = try JSONDecoder().decode(CurrentWeatherResponse.self, from: data)
                let weatherUI = self.convertToUIModel(weatherResponse)
                completion(.success(weatherUI))
            } catch {
                print("Decoding error: \(error)")
                completion(.failure(error))
            }
        }
        session.resume()
    }
    
    private func convertToUIModel(_ response: CurrentWeatherResponse) -> WeatherUI {
        return WeatherUI(
            temperature: "\(Int(response.main.temp))°C",
            cityName: response.name,
            description: response.weather.first?.description.capitalized ?? "Погода",
            humidity: "Влажность: \(response.main.humidity)%",
            pressure: "Давление: \(response.main.pressure) hPa",
            windSpeed: "Ветер: \(Int(response.wind.speed)) м/с",
            iconName: response.weather.first?.icon ?? "01d"
        )
    }
}

