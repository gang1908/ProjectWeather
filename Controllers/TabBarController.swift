//
//  TabBarController.swift
//  ProjectWeather
//
//  Created by Ангелина Голубовская on 7.09.25.
//

import UIKit

class TabBarController: UITabBarController {
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        let tabBarItem = UITabBarItem(title: "Погода", image: UIImage(systemName: "paperplane.fill")?.withRenderingMode(.alwaysOriginal), tag: 0)
        let tabBarItem1 = UITabBarItem(title: "Карта", image: UIImage(systemName: "map")?.withRenderingMode(.alwaysOriginal), tag: 1)
        let tabBarItem2 = UITabBarItem(title: "Настройки", image: UIImage(systemName: "gear")?.withRenderingMode(.alwaysOriginal), tag: 2)
     
        tabBarItem.setTitleTextAttributes([
            .foregroundColor: UIColor.black], for: .normal)
        tabBarItem1.setTitleTextAttributes([
            .foregroundColor: UIColor.black], for: .normal)
        tabBarItem2.setTitleTextAttributes([
            .foregroundColor: UIColor.black], for: .normal)
        
        
     
        let firstViewController = HomeController()
        let secondViewController = MapController()
        let thirdViewController = SettingsViewController()

        let navigationController = UINavigationController()
        navigationController.setViewControllers([firstViewController], animated: true)
        
        firstViewController.tabBarItem = tabBarItem
        secondViewController.tabBarItem = tabBarItem1
        thirdViewController.tabBarItem = tabBarItem2
        

        

        setViewControllers([navigationController, secondViewController, thirdViewController, ], animated: true)
    }
}
