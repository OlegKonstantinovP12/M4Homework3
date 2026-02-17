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
        let presenter = MainPagePresenter(view: mainVC, network: NetworkManager())
        mainVC.presenter = presenter
        
        return mainVC
    }
    
    static func createDetailsView(item: Current?, data: Data?) -> UIViewController {
        let detailsVC = DetailsView()
        let presenter = DetailsViewPresenter(item: item, image: data, view: detailsVC)
        detailsVC.presenter = presenter
        
        return detailsVC
    }
}
