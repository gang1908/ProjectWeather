//
//  SearchVC.swift
//  ProjectWeather
//
//  Created by Ангелина Голубовская on 8.09.25.
//

import UIKit

class SearchVC: UIView {
    
    let tableView: UITableView = {
        let tableView = UITableView()
        tableView.translatesAutoresizingMaskIntoConstraints = false
        tableView.register(UITableViewCell.self, forCellReuseIdentifier: "cell")
        tableView.backgroundColor = .clear
        return tableView
    }()
    
    
    let searchBar = UISearchBar()
    
    
    let cleanButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("Очистить", for: .normal)
        button.setTitleColor(.red, for: .normal)
        button.translatesAutoresizingMaskIntoConstraints = false
        button.backgroundColor = UIColor.white.withAlphaComponent(0.3)
        button.layer.cornerRadius = 10
        return button
    }()
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        
        setupUI()
        addSubview(searchBar)
        addSubview(cleanButton)
        addSubview(tableView)
        searchBarSettings()
        backgroundColor = .systemBlue
        setUpConstraint()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    func searchBarSettings() {
                searchBar.translatesAutoresizingMaskIntoConstraints = false
                searchBar.backgroundImage = UIImage()
                searchBar.backgroundColor = .clear
                
                searchBar.searchTextField.backgroundColor = UIColor.white.withAlphaComponent(0.1)
                searchBar.searchTextField.textColor = .white
                searchBar.searchTextField.tintColor = .white
                searchBar.searchTextField.attributedPlaceholder = NSAttributedString(
                    string: "Введите город...",
                    attributes: [NSAttributedString.Key.foregroundColor: UIColor.lightGray]
                )
                
                if let glassIcon = searchBar.searchTextField.leftView as? UIImageView {
                    glassIcon.image = glassIcon.image?.withRenderingMode(.alwaysTemplate)
                    glassIcon.tintColor = .white
                }
                
                searchBar.tintColor = .white
    }
    
    private func setUpConstraint() {
        NSLayoutConstraint.activate([
            searchBar.topAnchor.constraint(equalTo: safeAreaLayoutGuide.topAnchor, constant: 10),
            searchBar.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 10),
            searchBar.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -10),
            
            cleanButton.bottomAnchor.constraint(equalTo: safeAreaLayoutGuide.bottomAnchor, constant: -10),
            cleanButton.leadingAnchor.constraint(equalTo: leadingAnchor, constant: 150),
            cleanButton.trailingAnchor.constraint(equalTo: trailingAnchor, constant: -150),
            cleanButton.heightAnchor.constraint(equalToConstant: 40),
            
            tableView.topAnchor.constraint(equalTo: searchBar.bottomAnchor, constant: 5),
            tableView.leadingAnchor.constraint(equalTo: leadingAnchor),
            tableView.trailingAnchor.constraint(equalTo: trailingAnchor),
            tableView.bottomAnchor.constraint(equalTo: cleanButton.topAnchor, constant: -15)
            ])
    }
    func setupUI() {
        
    }
}
