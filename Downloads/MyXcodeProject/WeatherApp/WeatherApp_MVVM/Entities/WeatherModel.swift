//
//  WeatherModel.swift
//  WeatherApp_MVVM
//
//  Created by Nahid Askerli on 14.09.25.
//

import Foundation

struct WeatherModel: Decodable {
    let current: Current
    let request: Request
    let location: Location
    
    struct Current: Decodable {
        let temperature: Int
        let weather_icons: [String]
    }
    struct Request: Decodable {
        let query: String
    }
    struct Location: Decodable {
        let latitude: String
        let longitude: String
        
        enum CodingKeys: String, CodingKey {
            case latitude = "lat"
            case longitude = "lon"
        }
    }
}
