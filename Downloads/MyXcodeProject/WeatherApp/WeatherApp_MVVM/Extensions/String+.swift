//
//  String+.swift
//  WeatherApp_MVVM
//
//  Created by Nahid Askerli on 15.10.25.
//

import Foundation

extension String {
    func asDouble() -> Double{
        return Double(self) ?? .zero
    }
}
