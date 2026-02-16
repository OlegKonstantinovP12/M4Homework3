//
//  SearchViewPresenter.swift
//  M4Homework3
//
//  Created by Oleg Konstantinov on 16.02.2026.
//

import Foundation

protocol SearchViewPresenterProtocol: AnyObject {
    var cities: SearchArray { get }
    func search(from string: String)
}

final class SearchViewPresenter: SearchViewPresenterProtocol {
    var cities: SearchArray = []
    weak var view: SearchViewProtocol?
    let network: NetworkManagerProtocol
    
    init(view: SearchViewProtocol?, network: NetworkManagerProtocol) {
        self.view = view
        self.network = network
    }
    
    func search(from string: String) {
        network.getWeather(page: .search, city: string) {[weak self] (result: Result<SearchArray, Error>) in
            guard let self else { return }
            switch result {
            case .success(let success):
                DispatchQueue.main.async {
                    self.cities = success
                    self.view?.updateTable()
                }
            case .failure(let failure):
                print(failure.localizedDescription)
            }
        }
    }
}
