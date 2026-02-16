//
//  MainPage.swift
//  M4Homework3
//
//  Created by Oleg Konstantinov on 14.02.2026.
//

import UIKit

protocol MainPageProtocol: AnyObject {
    func uploadData()
}
class MainPage: UIViewController, MainPageProtocol {
    var presenter: MainViewPresenterProtocol!
    var searchCity: SearchViewProtocol!
    
    var weatherLabel = ExtraBoldLabel(size: 60, weight: .heavy)
    var degreeLabel = ExtraBoldLabel(size: 60, weight: .heavy)
    var cityLabel = ExtraBoldLabel(size: 55, weight: .bold)
    
    private lazy var imageWeather: UIImageView = {
        $0.translatesAutoresizingMaskIntoConstraints = false
        $0.contentMode = .scaleAspectFit
        $0.image = UIImage(named: "113")
        return $0
    }(UIImageView())
    
    private lazy var searchButton: UIButton = {
        $0.translatesAutoresizingMaskIntoConstraints = false
        $0.setImage(UIImage(systemName: "magnifyingglass"), for: .normal)
        $0.tintColor = .gray
        $0.backgroundColor = UIColor(red: 1, green: 1, blue: 1, alpha: 0.3)
        $0.layer.cornerRadius = 20
        $0.addTarget(self, action: #selector(openSearch), for: .touchUpInside)
        return $0
    }(UIButton())
    
    override func viewDidLoad() {
        super.viewDidLoad()
        presenter.fetchWeather(city: "Москва")
        view.backgroundColor = .gray
        view.addSubview(imageWeather)
        view.addSubview(cityLabel)
        view.addSubview(weatherLabel)
        view.addSubview(degreeLabel)
        view.addSubview(searchButton)
        view.addVerticalGradientLayer()
        setUpConstraints()
    }
    
    func uploadData() {
        guard let current = presenter.current else { return }
        weatherLabel.text = String(format: "%.0f", current.current.tempC.rounded())
        degreeLabel.text = "◦"
        cityLabel.text = current.location.name
        if let image = presenter.image {
            imageWeather.image = UIImage(data: image)
        }
    }
    
    @objc
    func openSearch() {
        let searchVC = Assembly.createSearchView()
        if let searchVC = searchVC as? SearchView {
            searchVC.delegate = self
        }
        
        if let sheet = searchVC.sheetPresentationController {
            sheet.detents = [.large()]
            sheet.prefersGrabberVisible = true
        }
        self.present(searchVC, animated: true)
    }
}
//MARK: - setup Constraints
extension MainPage {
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
            degreeLabel.topAnchor.constraint(equalTo: cityLabel.bottomAnchor, constant: 0),
            searchButton.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            searchButton.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -20),
            searchButton.heightAnchor.constraint(equalToConstant: 40),
            searchButton.widthAnchor.constraint(equalTo: searchButton.heightAnchor, multiplier: 1)
            
        ])
    }
}
//MARK: - SearchView Delegate
extension MainPage: SearchViewDelegate {
    func searchCity(_ string: String) {
        presenter.fetchWeather(city: string)
    }
}
