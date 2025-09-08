//
//  SearchController.swift
//  ProjectWeather
//
//  Created by Ангелина Голубовская on 8.09.25.
//

import UIKit

class SearchController: UIViewController {
    
    private let customView = SearchVC()
    
    override func loadView() {
        view = customView
    }
    
    private var recentCities: [String] = [] { didSet { save(key: "recentCities", value: recentCities) } }
    private var favoriteCities: [String] = [] { didSet { save(key: "favoriteCities", value: favoriteCities) } }
    
    private let allCities = ["Минск","Гродно","Рига","Варшава","Лондон","Берлин","Ивье","Амстердам","Вильнюс","Нью-Йорк"]
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupActions()
        customView.searchBar.delegate = self
        customView.tableView.delegate = self
        customView.tableView.dataSource = self
    }
    

    private func setupActions() {
        customView.cleanButton.addTarget(self, action: #selector(cleanButtonTapped), for: .touchUpInside)
        }

    @objc private func cleanButtonTapped() {
        recentCities.removeAll()
        customView.tableView.reloadSections([0], with: .automatic)
        }
    
    private func save(key: String, value: [String]) {
        UserDefaults.standard.set(value, forKey: key)
       }
    
    private func loadData() {
        recentCities = UserDefaults.standard.stringArray(forKey: "recentCities") ?? []
        favoriteCities = UserDefaults.standard.stringArray(forKey: "favoriteCities") ?? []
    }
}

extension SearchController: UISearchBarDelegate {
    func searchBar(_ searchBar: UISearchBar, textDidChange searchText: String) {
        let suggestions = allCities.filter { $0.lowercased().hasPrefix(searchText.lowercased()) }
        if let first = suggestions.first {
            searchBar.text = first
        }
    }
    
    func searchBarSearchButtonClicked(_ searchBar: UISearchBar) {
        guard let text = searchBar.text, !text.isEmpty else { return }
        if !recentCities.contains(text) {
            recentCities.insert(text, at: 0)
        }
        customView.tableView.reloadSections([0], with: .automatic)
        searchBar.text = ""
        searchBar.resignFirstResponder()
    }
}


extension SearchController: UITableViewDelegate {
    
    func tableView(_ tableView: UITableView, trailingSwipeActionsConfigurationForRowAt indexPath: IndexPath) -> UISwipeActionsConfiguration? {
        
        if indexPath.section == 0 {
            let deleteAction = UIContextualAction(style: .destructive, title: "Удалить") { [weak self] _, _, completionHandler in
                self?.recentCities.remove(at: indexPath.row)
                tableView.deleteRows(at: [indexPath], with: .automatic)
                completionHandler(true)
            }
            
            let favoriteAction = UIContextualAction(style: .normal, title: "В избранное") { [weak self] _, _, completionHandler in
                guard let self = self else { return }
                let city = self.recentCities[indexPath.row]
                if !self.favoriteCities.contains(city) {
                    self.favoriteCities.insert(city, at: 0)
                    tableView.reloadSections([1], with: .automatic)
                }
                completionHandler(true)
            }
            favoriteAction.backgroundColor = .systemOrange
            
            return UISwipeActionsConfiguration(actions: [deleteAction, favoriteAction])
        } else {
            let deleteAction = UIContextualAction(style: .destructive, title: "Удалить") { [weak self] _, _, completionHandler in
                self?.favoriteCities.remove(at: indexPath.row)
                tableView.deleteRows(at: [indexPath], with: .automatic)
                completionHandler(true)
            }
            return UISwipeActionsConfiguration(actions: [deleteAction])
        }
    }
}
    
    
 extension SearchController: UITableViewDataSource {
     
     func numberOfSections(in tableView: UITableView) -> Int { 2 }
        
     func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
            return section == 0 ? recentCities.count : favoriteCities.count
        }
        
        func tableView(_ tableView: UITableView, titleForHeaderInSection section: Int) -> String? {
            return section == 0 ? "Недавние города" : "Избранные"
        }
        
        func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
            let cell = tableView.dequeueReusableCell(withIdentifier: "cell", for: indexPath)
            cell.backgroundColor = UIColor.white.withAlphaComponent(0.3)
            
            let cityName = indexPath.section == 0 ? recentCities[indexPath.row] : favoriteCities[indexPath.row]
            var content = cell.defaultContentConfiguration()
            content.text = cityName
            cell.contentConfiguration = content
            
            return cell
        }
    }
