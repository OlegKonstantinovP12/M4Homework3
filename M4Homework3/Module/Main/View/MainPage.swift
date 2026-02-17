//
//  MainPage.swift
//  M4Homework3
//
//  Created by Oleg Konstantinov on 14.02.2026.
//

import UIKit

protocol MainPageProtocol: AnyObject {
    func uploadData()
    func reloadTable()
}
class MainPage: UIViewController, MainPageProtocol {
    
    var presenter: MainPagePresenterProtocol!
    private lazy var titleLabel = ExtraBoldLabel(size: 20, weight: .bold)
    
    private lazy var searchTextField: UITextField = {
        let spacer = UIView(frame: CGRect(x: 0, y: 0, width: 15, height: 0))
        $0.translatesAutoresizingMaskIntoConstraints = false
        $0.delegate = self
        $0.placeholder = "Поиск..."
        $0.layer.cornerRadius = 20
        $0.layer.borderWidth = 1
        $0.layer.borderColor = CGColor(red: 145/255, green: 145/255, blue: 145/255, alpha: 1)
        $0.leftView = spacer
        $0.leftViewMode = .always
        $0.rightView = spacer
        $0.rightViewMode = .always
        $0.autocorrectionType = .no
        return $0
    }(UITextField())
    
    private lazy var tableView: UITableView = {
        $0.translatesAutoresizingMaskIntoConstraints = false
        $0.register(UITableViewCell.self, forCellReuseIdentifier: "cell")
        $0.dataSource = self
        $0.delegate = self
        return $0
    }(UITableView())
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .white
        titleLabel.text = "Введите город"
        view.addSubview(titleLabel)
        view.addSubview(searchTextField)
        view.addSubview(tableView)
        searchTextField.addTarget(self, action: #selector(getCities), for: .allEditingEvents)
        setupConstraints()
    }
    
    override func viewDidDisappear(_ animated: Bool) {
        super.viewDidDisappear(animated)
        searchTextField.text = ""
        presenter.clear()
    }
    
    func uploadData() {
        let detaisVC = Assembly.createDetailsView(item: presenter.current, data: presenter.image)
        navigationController?.pushViewController(detaisVC, animated: true)
    }
    
    func reloadTable() {
        tableView.reloadData()
    }
}

extension MainPage: UITextFieldDelegate {
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        textField.resignFirstResponder()
        if textField.text?.lowercased() == presenter.search.first?.name.lowercased() || presenter.search.count == 1 {
            guard let text = textField.text else { return true }
            presenter.fetchWeather(page: .current, city: text)
        }
        return true
    }
    
    @objc
    func getCities() {
        guard let text = self.searchTextField.text else { return }
        self.presenter.fetchWeather(page: .search, city: text)
    }
}

extension MainPage: UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        presenter.search.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "cell", for: indexPath)
        var config  = cell.defaultContentConfiguration()
        config.text = presenter.search[indexPath.row].cityAndCountry
        config.textProperties.font = .systemFont(ofSize: 14, weight: .light)
        cell.contentConfiguration = config
        return cell
    }
}

extension MainPage: UITableViewDelegate {
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath) {
        searchTextField.resignFirstResponder()
        presenter.fetchWeather(page: .current, city: presenter.search[indexPath.row].name)
        dismiss(animated: true)
    }
}

extension MainPage {
    func setupConstraints() {
        NSLayoutConstraint.activate([
            titleLabel.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 40),
            titleLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            titleLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            searchTextField.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 10),
            searchTextField.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            searchTextField.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            searchTextField.heightAnchor.constraint(equalToConstant: 44),
            
            tableView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            tableView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            tableView.topAnchor.constraint(equalTo: searchTextField.bottomAnchor, constant: 10),
            tableView.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -20),
        ])
    }
}
