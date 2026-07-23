//
//  WeatherResponse.swift
//  WeatherApp
//
//  Created by DivyaKarunakaran on 24/07/2026.
//

import Foundation

struct WeatherResponse: Codable {

    let latitude: Double
    let longitude: Double
    let currentWeather: CurrentWeather
    
    enum CodingKeys: String, CodingKey {
           case latitude
           case longitude
           case currentWeather = "current_weather"
       }

}

struct CurrentWeather: Codable {

    let temperature: Double
    let windspeed: Double

}
