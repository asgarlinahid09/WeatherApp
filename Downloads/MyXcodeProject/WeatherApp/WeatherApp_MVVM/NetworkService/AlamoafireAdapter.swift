//
//  AlamofireAdapter.swift
//  WeatherApp_MVVM
//
//  Created by Nahid Askerli on 14.09.25.
//

import Foundation
import Alamofire


typealias NetworkError = AFError

final class AlamofireAdapter: APIService {
    func fetchWeather(
        with cityName: String,
        completion: @escaping (Result<WeatherModel,NetworkError>) -> Void
    ) {
        AF
            .request(
                "http://api.weatherstack.com/current?access_key=2347ec002bbbacb517b30c9b06169126&query=\(cityName)"
            ).responseDecodable(of: WeatherModel.self) { response in
                switch response.result {
                case .success(let model):
                    completion(.success(model))
                case .failure(let error):
                    completion(.failure(error))
                }
            }
    }
}
