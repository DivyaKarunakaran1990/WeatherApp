//
//  ContentView.swift
//  WeatherApp
//
//  Created by DivyaKarunakaran on 24/07/2026.
//

import SwiftUI

struct ContentView: View {

    @State private var viewModel = WeatherViewModel()

    var body: some View {

        VStack(spacing: 20) {

            if let weather = viewModel.weather {

                Text("Temperature")
                    .font(.headline)

                Text("\(weather.currentWeather.temperature) °C")
                    .font(.largeTitle)

                Text("Wind: \(weather.currentWeather.windspeed) km/h")

            } else {

                Text("Loading weather...")
            }
        }
        .task {

            await viewModel.loadWeather()

        }
    }
}

#Preview {
    ContentView()
}
