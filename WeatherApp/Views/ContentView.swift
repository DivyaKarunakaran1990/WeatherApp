//
//  ContentView.swift
//  WeatherApp
//
//  Created by DivyaKarunakaran on 24/07/2026.
//

import SwiftUI

struct ContentView: View {
    
    @State private var viewModel = WeatherViewModel()
    
    @State private var cityName = ""
    
    var body: some View {
        
        ZStack {
            
            LinearGradient(
                colors: [.blue, .cyan],
                startPoint: .top,
                endPoint: .bottom
            )
            .ignoresSafeArea()
            
            
            VStack(spacing: 25) {
                
                VStack(spacing: 5) {

                    Image(systemName: "cloud.sun.fill")
                        .font(.system(size: 50))
                        .foregroundStyle(.white)

                    Text("Weather App")
                        .font(.largeTitle)
                        .bold()
                        .foregroundStyle(.white)

                    Text("Search weather anywhere")
                        .font(.subheadline)
                        .foregroundStyle(.white.opacity(0.8))

                }
                .padding(.top, 40)
                
                HStack {
                    
                    TextField("Enter city", text: $cityName)
                        .textFieldStyle(.roundedBorder)
                    
                    Button("Search") {
                        
                        Task {
                            await viewModel.searchWeather(city: cityName)
                        }
                    }
                    .font(.headline)
                    .foregroundStyle(.white)
                    .padding(.horizontal, 20)
                    .padding(.vertical, 12)
                    .background(
                          RoundedRectangle(cornerRadius: 50)
                              .fill(.blue)
                          )
                }
                .padding()
                
                
                if let weather = viewModel.weather {
                    
                    Text(weather.name)
                        .font(.largeTitle)
                        .bold()
                        .foregroundStyle(.white)
                    
                    
                    VStack(spacing: 15) {
                        
                        Text("\(Int(weather.main.temp))°C")
                            .font(.system(size: 70))
                            .bold()
                        
                        
                        Text(weather.weather.first?.description.capitalized ?? "")
                            .font(.title3)
                        
                        
                        Divider()
                        
                        
                        HStack(spacing: 40) {
                            
                            VStack {
                                Image(systemName: "humidity")
                                Text("\(weather.main.humidity)%")
                                Text("Humidity")
                                    .font(.caption)
                            }
                            
                            
                            VStack {
                                Image(systemName: "wind")
                                Text("\(weather.wind.speed)")
                                Text("Wind")
                                    .font(.caption)
                            }
                        }
                        
                    }
                    .padding()
                    .frame(maxWidth: .infinity)
                    .background(.white)
                    .clipShape(RoundedRectangle(cornerRadius: 25))
                    .padding()
                    
                } else {
                    
                    Text("Search for a city")
                        .foregroundStyle(.white)
                    
                }
                
            }
        }
    }
}


#Preview {
    ContentView()
}
