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
/*
 [
     {
         "id": 2960726,
         "name": "Маланг",
         "region": "East Java",
         "country": "Индонезия",
         "lat": -7.98,
         "lon": 112.63,
         "url": "east-java"
     },
     {
         "id": 714563,
         "name": "Малага",
         "region": "Andalucia",
         "country": "Испания",
         "lat": 36.72,
         "lon": -4.42,
         "url": "andalucia"
     },
     {
         "id": 2449030,
         "name": "Малатья",
         "region": "Malatya",
         "country": "Турция",
         "lat": 38.35,
         "lon": 38.31,
         "url": "malatya"
     },
     {
         "id": 1678168,
         "name": "Малакка",
         "region": "Melaka",
         "country": "Малайзия",
         "lat": 2.2,
         "lon": 102.25,
         "url": "melaka"
     },
     {
         "id": 1678033,
         "name": "Малакка",
         "region": "Melaka",
         "country": "Малайзия",
         "lat": 2.2,
         "lon": 102.25,
         "url": "melaka"
     }
 ]
 */
