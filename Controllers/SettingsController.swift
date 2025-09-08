//
//  TabBarController.swift
//  ProjectWeather
//
//  Created by Ангелина Голубовская on 3.09.25.
//

import UIKit

class SettingsViewController: UIViewController, UITableViewDelegate, UITableViewDataSource {
    
    var tableView = UITableView()
    
    let sectionTitles = [
        "Единицы измерения",
        "Отображение",
        "Приватность и уведомления"
    ]
    
    let sections = [
        ["Градусы Цельсия", "Градусы Фаренгейта"],
        ["Ночной режим"],
        ["Уведомления"]
    ]
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBlue
        tableView = UITableView(frame: view.bounds, style: .insetGrouped)
        tableView.backgroundColor = .clear
        tableView.separatorStyle = .singleLine
        tableView.separatorColor = .white.withAlphaComponent(0.1)
        tableView.separatorInset = UIEdgeInsets(top: 0, left: 20, bottom: 0, right: 0)
        
        tableView.register(UITableViewCell.self, forCellReuseIdentifier: "cell")
        tableView.delegate = self
        tableView.dataSource = self
        
        view.addSubview(tableView)
    }
    

    func numberOfSections(in tableView: UITableView) -> Int {
        return sections.count
    }
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return sections[section].count
    }
    
    func tableView(_ tableView: UITableView, titleForHeaderInSection section: Int) -> String? {
        return sectionTitles[section]
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        let cell = tableView.dequeueReusableCell(withIdentifier: "cell", for: indexPath)
        
        let title = sections[indexPath.section][indexPath.row]
        cell.textLabel?.text = title
        cell.textLabel?.textColor = .label
        
        let switchView = UISwitch()
        switchView.tag = indexPath.section * 10 + indexPath.row
        switchView.addTarget(self, action: #selector(switchChanged(_:)), for: .valueChanged)
        
        switch title {
        case "Градусы Цельсия":
            switchView.isOn = SettingsModel.shared.temperature == .celsius
        case "Градусы Фаренгейта":
            switchView.isOn = SettingsModel.shared.temperature == .fahrenheit
        case "Ночной режим":
            switchView.isOn = SettingsModel.shared.isNightMode
        case "Уведомления":
            switchView.isOn = SettingsModel.shared.notificationsEnabled
        default:
            break
        }
        
        cell.accessoryView = switchView
        
        return cell
    }
    
    
    @objc func switchChanged(_ sender: UISwitch) {
        guard let cell = sender.superview as? UITableViewCell else { return }
        guard let title = cell.textLabel?.text else { return }
        
        switch title {
        case "Градусы Цельсия":
            SettingsModel.shared.temperature = sender.isOn ? .celsius : .fahrenheit
        case "Градусы Фаренгейта":
            SettingsModel.shared.temperature = sender.isOn ? .fahrenheit : .celsius
        case "Ночной режим":
            SettingsModel.shared.isNightMode = sender.isOn
        case "Уведомления":
            SettingsModel.shared.notificationsEnabled = sender.isOn
        default:
            break
        }
    }
}

