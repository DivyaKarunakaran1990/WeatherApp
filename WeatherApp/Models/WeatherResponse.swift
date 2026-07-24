//
//  WeatherResponse.swift
//  WeatherApp
//
//  Created by DivyaKarunakaran on 24/07/2026.
//

import Foundation

struct WeatherResponse: Codable {

    let name: String
    let main: MainWeather
    let wind: Wind
    let weather: [Weather]

}


struct MainWeather: Codable {

    let temp: Double
    let humidity: Int

}


struct Wind: Codable {

    let speed: Double

}


struct Weather: Codable {

    let description: String

}
