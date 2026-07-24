//
//  WeatherViewModel.swift
//  WeatherApp
//
//  Created by DivyaKarunakaran on 24/07/2026.
//

import Foundation

@Observable
class WeatherViewModel {

    var weather: WeatherResponse?

    private let service = WeatherAPIService()


    func searchWeather(city: String) async {

        do {

            weather = try await service.fetchWeather(city: city)

        } catch {

            print(error)

        }
    }
}
