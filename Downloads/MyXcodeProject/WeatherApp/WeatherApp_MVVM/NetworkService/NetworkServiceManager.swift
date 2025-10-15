//
//  NetworkServiceManager.swift
//  WeatherApp_MVVM
//
//  Created by Nahid Askerli on 14.09.25.
//

import Foundation


final class NetworkServiceManager {
    
    private let service: APIService
    static let shared =  NetworkServiceManager()
    
    init() {
        self.service = AlamofireAdapter()
    }
    
    func fetchWeather(city: String,completion: @escaping (
        Result<WeatherModel, NetworkError>) -> Void
    ) {
        service.fetchWeather(with: city, completion: completion)
    }
}
