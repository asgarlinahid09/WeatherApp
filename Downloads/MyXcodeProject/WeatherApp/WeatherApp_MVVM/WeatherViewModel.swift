//
//  WeatherViewModel.swift
//  WeatherApp_MVVM
//
//  Created by Nahid Askerli on 14.09.25.
//

import Foundation

protocol WeatherViewModelDelegate{
    func render(state: WeatherViewModel.State)
}

final class WeatherViewModel {
    
    enum State {
        case loading
        case result(WeatherModel)
        case reset
        case openMap(WeatherModel.Location)
        case error(NetworkError)
    }
    private let networkManager = NetworkServiceManager.shared
    private var delegate: WeatherViewModelDelegate? = nil
    private var currentLocation: WeatherModel.Location? = nil
    
    func subscribe(_ delegate: WeatherViewModelDelegate) {
        self.delegate = delegate
    }
    
    func fetch(city: String) {
        guard !city.isEmpty else {
            self.delegate?.render(state: .reset)
            return
        }
        self.delegate?.render(state: .loading)
        networkManager.fetchWeather(city: city){ result in
            switch result {
            case .success(let succes):
                self.currentLocation = succes.location
                self.delegate?.render(state: .result(succes))
            case .failure(let error):
                self.delegate?.render(state: .error(error))
            }
        }
    }
    
    func showMap(){
        guard let currentLocation else {
            return
        }
        self.delegate?.render(state: .openMap(currentLocation))
    }
}
