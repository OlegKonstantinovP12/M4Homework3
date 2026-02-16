//
//  Assembly.swift
//  M4Homework3
//
//  Created by Oleg Konstantinov on 15.02.2026.
//

import UIKit

class Assembly {
    static func createMainView() -> UIViewController {
        let mainVC = MainPage()
        let presenter = MainViewPresenter(view: mainVC, network: NetworkManager())
        mainVC.presenter = presenter
        
        return mainVC
    }
    static func createSearchView() -> UIViewController {
        let searchVC = SearchView()
        let presenter = SearchViewPresenter(view: searchVC, network: NetworkManager())
        searchVC.presenter = presenter
        
        return searchVC
    }
}
