//
//  NetworkManager.swift
//  M4Homework3
//
//  Created by Oleg Konstantinov on 15.02.2026.
//

import Foundation

protocol NetworkManagerProtocol: AnyObject {
    func getWeather<T>(page: Pages, city: String?, completion: @escaping (Result<T, Error>) -> Void) where T: Decodable
    func getImage(url: String, completion: @escaping (Result<Data, Error>) -> Void)
}

final class NetworkManager: NetworkManagerProtocol {
    let apiKey: String = ""

    
    func getWeather<T>(page: Pages, city: String?, completion: @escaping (Result<T, Error>) -> Void) where T : Decodable {
        guard let url = URL(string: "https://api.weatherapi.com/v1/\(page.rawValue).json?key=\(apiKey)&q=\(city ?? "Москва")&lang=ru") else {
            print("неверный урл")
            return
        }
        
        
        let request = URLRequest(url: url)
        URLSession.shared.dataTask(with: request) { data, _, error in
            guard error == nil else {
                completion(.failure(URLError(.badURL)))
                return
            }
            
            guard let data else {
                completion(.failure(URLError(.dataNotAllowed)))
                return
            }
            
            do {
                let weather = try JSONDecoder().decode(T.self, from: data)
                completion(.success(weather))
            } catch {
                completion(.failure(error))
            }
        }.resume()
    }
    
    func getImage(url: String, completion: @escaping (Result<Data, Error>) -> Void) {
        let cacheKey = url as NSString
        if let cachedData = ImageCache.shared.object(forKey: cacheKey) {
            completion(.success(cachedData as Data))
            return
        }
        
        guard let url = URL(string: "https:\(url)") else {
            completion(.failure(URLError(.badURL)))
            return
        }
        let request = URLRequest(url: url)
        URLSession.shared.dataTask(with: request) { data, _, error in
            guard error == nil else {
                completion(.failure(error!))
                return
            }
            guard let data else {
                completion(.failure(URLError(.dataNotAllowed)))
                return
            }
            ImageCache.shared.setObject(data as NSData, forKey: cacheKey)
            print(ImageCache.shared)
            completion(.success(data))
            
        }.resume()
    }
}
