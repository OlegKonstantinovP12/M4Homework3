//
//  Search.swift
//  M4Homework3
//
//  Created by Oleg Konstantinov on 15.02.2026.
//

import Foundation

struct Search: Decodable {
    let name: String
    let country: String
    var cityAndCountry: String {
        "\(name), \(country)"
    }
}

typealias SearchArray = [Search]
