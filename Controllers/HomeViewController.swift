//
//  ViewController.swift
//  ProjectWeather
//
//  Created by Ангелина Голубовская on 29.07.25.
//

import UIKit

class HomeController: UIViewController {
    
    private let customView = HomeVc()
    
    override func loadView() {
        view = customView
    }
    private var weatherUI: WeatherUI? {
        didSet {
            updateUI()
        }
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        loadWeatherData()
        customView.collectionView.delegate = self
        customView.collectionView.dataSource = self
        customView.searchButton.addTarget(self, action: #selector(searchButtonTapped), for: .touchUpInside)
    }
    
    @objc private func searchButtonTapped() {
        let controller = SearchController()
        present(controller, animated: true)
    }
    
    private func loadWeatherData() {
        APIManager().loadWeather(city: "Paris") { [weak self] result in
            DispatchQueue.main.async {
                switch result {
                case .success(let weatherUI):
                    self?.weatherUI = weatherUI
                case .failure(let error):
                    self?.show(error)
                }
            }
        }
    }
    
    private func show(_ error: Error?) {
       let message = error == nil ? "data is empty" : error?.localizedDescription
       let controller = UIAlertController(title: "Error", message: message, preferredStyle: .alert)
       present(controller, animated: true)
   }
    
    private func updateUI() {
        guard let weather = weatherUI else { return }
        
        customView.temperatureLabel.text = weather.temperature
        customView.weatherLabel.text = weather.description
        customView.locationLabel.text = weather.cityName
        customView.humidityLabel.text = weather.humidity
        customView.pressureLabel.text = weather.pressure
        customView.windLabel.text = weather.windSpeed
        customView.imageView.image = UIImage(named: weather.iconName)
        
    }
}
    extension HomeController: UICollectionViewDelegate, UICollectionViewDataSource, UICollectionViewDelegateFlowLayout {
        func collectionView(_ collectionView: UICollectionView, numberOfItemsInSection section: Int) -> Int {
            customView.weatherData.count
        }
        
        func collectionView(_ collectionView: UICollectionView, cellForItemAt indexPath: IndexPath) -> UICollectionViewCell {
            guard let cell = collectionView.dequeueReusableCell(withReuseIdentifier: "WeatherCell", for: indexPath) as? WeatherCell else {
                return UICollectionViewCell()
            }
            let weather = customView.weatherData[indexPath.row]
            cell.configure(with: weather)
            return cell
        }
        
        func collectionView(_ collectionView: UICollectionView, layout collectionViewLayout: UICollectionViewLayout, sizeForItemAt indexPath: IndexPath) -> CGSize {
            return CGSize(width: 80, height: 100)
        }
        
    }
    
