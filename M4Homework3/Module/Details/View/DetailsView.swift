//
//  DetailsView.swift
//  M4Homework3
//
//  Created by Oleg Konstantinov on 16.02.2026.
//

import UIKit

protocol DetailsViewProtocol: AnyObject { }

class DetailsView: UIViewController, DetailsViewProtocol {
    var presenter: DetailsViewPresenterProtocol!
    
    var weatherLabel = ExtraBoldLabel(size: 60, weight: .heavy)
    var degreeLabel = ExtraBoldLabel(size: 60, weight: .heavy)
    var cityLabel = ExtraBoldLabel(size: 55, weight: .bold)
    var conditionLabel = ExtraBoldLabel(size: 25, weight: .light)
    
    private lazy var imageWeather: UIImageView = {
        $0.translatesAutoresizingMaskIntoConstraints = false
        $0.contentMode = .scaleAspectFit
        $0.image = UIImage(named: "113")
        return $0
    }(UIImageView())
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .gray
        setupUI(item: presenter)
        setUpConstraints()
    }
    
    func setupUI(item: DetailsViewPresenterProtocol) {
        view.addSubview(imageWeather)
        view.addSubview(cityLabel)
        view.addSubview(weatherLabel)
        view.addSubview(degreeLabel)
        view.addSubview(conditionLabel)
        
        if let image = item.image {
            imageWeather.image = UIImage(data: image)
        }
        if let weather = item.item {
            weatherLabel.text = String(format: "%.0f", weather.current.tempC.rounded())
            degreeLabel.text = "◦"
            cityLabel.text = weather.location.name
            conditionLabel.text = weather.current.condition.text
        }
    }
}

//MARK: - setup Constraints
extension DetailsView {
    private func setUpConstraints() {
        NSLayoutConstraint.activate([
            imageWeather.heightAnchor.constraint(equalToConstant: 150),
            imageWeather.widthAnchor.constraint(equalTo: imageWeather.heightAnchor),
            imageWeather.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            imageWeather.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 20),
            
            cityLabel.topAnchor.constraint(equalTo: imageWeather.bottomAnchor, constant: 10),
            cityLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            cityLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            cityLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),

            weatherLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            weatherLabel.topAnchor.constraint(equalTo: cityLabel.bottomAnchor, constant: 10),
            degreeLabel.leadingAnchor.constraint(equalTo: weatherLabel.trailingAnchor, constant: 1),
            degreeLabel.topAnchor.constraint(equalTo: cityLabel.bottomAnchor, constant: 1),
            
            conditionLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            conditionLabel.topAnchor.constraint(equalTo: weatherLabel.bottomAnchor, constant: -5)
        ])
    }
}
