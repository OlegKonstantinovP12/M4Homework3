//
//  Current.swift
//  M4Homework3
//
//  Created by Oleg Konstantinov on 15.02.2026.
//

import Foundation

struct Current: Decodable {
    let location: CurrentLocation
    let current: CurrentTemperature
}

struct CurrentLocation: Decodable {
    let name: String
    let country: String
    let localTime: String
    
    enum CodingKeys: String, CodingKey {
        case name
        case country
        case localTime = "localtime"
    }
}

struct CurrentTemperature: Decodable {
    let tempC: Double
    let tempF: Double
    let condition: Condition
    
    enum CodingKeys: String, CodingKey {
        case tempC = "temp_c"
        case tempF = "temp_f"
        case condition
    }
}

struct Condition: Decodable {
    let text: String
    let icon: String

}


