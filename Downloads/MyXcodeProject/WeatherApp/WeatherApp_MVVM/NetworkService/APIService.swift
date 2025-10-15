//
//  APIService.swift
//  WeatherApp_MVVM
//
//  Created by Nahid Askerli on 14.09.25.
//

import Foundation


protocol APIService {
    func fetchWeather(
        with cityName: String,
        completion: @escaping(
            Result<WeatherModel,NetworkError>
        ) -> Void
    )
}
