//
//  DetailsViewPresenter.swift
//  M4Homework3
//
//  Created by Oleg Konstantinov on 16.02.2026.
//

import Foundation

protocol DetailsViewPresenterProtocol: AnyObject {
    var item: Current? { get }
    var image: Data? { get }
}

final class DetailsViewPresenter: DetailsViewPresenterProtocol {
    var item: Current?
    var image: Data?
    weak var view: DetailsViewProtocol?
    
    init(item: Current?, image: Data? = nil, view: DetailsViewProtocol? = nil) {
        self.item = item
        self.image = image
        self.view = view
    }
}
