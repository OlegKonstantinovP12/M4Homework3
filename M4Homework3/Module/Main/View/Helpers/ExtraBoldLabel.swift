//
//  ExtraBoldLabel.swift
//  M4Homework3
//
//  Created by Oleg Konstantinov on 15.02.2026.
//

import UIKit


final class ExtraBoldLabel: UILabel {
    init(size: CGFloat = 20, weight: UIFont.Weight = .bold, color: UIColor = .black) {
        super.init(frame: .zero)
        configure(size: size, weight: weight, color: color)
    }
    
    func configure(size: CGFloat, weight: UIFont.Weight, color: UIColor) {
        self.translatesAutoresizingMaskIntoConstraints = false
        self.font = .systemFont(ofSize: size, weight: weight)
        self.textColor = color
        self.numberOfLines = 0
        self.textAlignment = .center
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}
