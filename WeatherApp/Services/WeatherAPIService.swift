//
//  WeatherAPIService.swift
//  WeatherApp
//
//  Created by DivyaKarunakaran on 24/07/2026.
//

import Foundation

class WeatherAPIService {

    func fetchWeather() async throws -> WeatherResponse {

        guard let url = URL(string: "https://api.open-meteo.com/v1/forecast?latitude=-41.2865&longitude=174.7762&current_weather=true") else {
            throw URLError(.badURL)
        }

        let (data, _) = try await URLSession.shared.data(from: url)

        let weather = try JSONDecoder()
            .decode(WeatherResponse.self, from: data)

        return weather
    }
}


//https://api.openweathermap.org/data/2.5/weather?q=Wellington,NZ&appid=YOUR_KEY&units=metric
