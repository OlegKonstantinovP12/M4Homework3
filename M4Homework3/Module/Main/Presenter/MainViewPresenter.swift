//
//  MainViewPresenter.swift
//  M4Homework3
//
//  Created by Oleg Konstantinov on 15.02.2026.
//

import Foundation

protocol MainViewPresenterProtocol: AnyObject {
    var current: Current? { get }
    var search: SearchArray { get }
    var image: Data? { get }
    func fetchWeather(city: String)
}

class MainViewPresenter: MainViewPresenterProtocol {
    weak var view: MainPageProtocol?
    let network: NetworkManagerProtocol
    init(view: MainPageProtocol?, network: NetworkManagerProtocol) {
        self.view = view
        self.network = network
    }
    
    var search: SearchArray = []
    var current: Current?
    var image: Data?
    
    func fetchWeather(city: String) {
        
        network.getWeather(page: .current, city: city) {[weak self] (result: Result<Current, Error>) in
            guard let self else { return }
            switch result {
            case .success(let success):
                DispatchQueue.main.async {
                    self.current = success
                    self.fetchImages(url: self.current?.current.condition.icon ?? "")
                }
            case .failure(let failure):
                print(failure.localizedDescription)
            }
        }
    }
    
    func fetchImages(url: String) {
        network.getImage(url: url) { [weak self] result in
            guard let self else { return }
            switch result {
            case .success(let success):
                DispatchQueue.main.async {
                    self.image = success
                    self.view?.uploadData()
                }
            case .failure(let failure):
                print(failure.localizedDescription)
            }
        }
    }
}
