//
//  HomeVc.swift
//  ProjectWeather
//
//  Created by Ангелина Голубовская on 8.09.25.
//

import UIKit

class HomeVc: UIView {
    
     let scrollView = UIScrollView()
     let contentView = UIView()
    
    let searchButton: UIButton = {
        let button = UIButton(type: .system)
        let config = UIImage.SymbolConfiguration(pointSize: 20, weight: .medium)
        let searchImage = UIImage(systemName: "magnifyingglass", withConfiguration: config)
        button.setImage(searchImage, for: .normal)
        button.translatesAutoresizingMaskIntoConstraints = false
        button.tintColor = .white
        button.backgroundColor = UIColor.white.withAlphaComponent(0.2)
        button.layer.cornerRadius = 25
        button.layer.shadowColor = UIColor.black.cgColor
        button.layer.shadowOffset = CGSize(width: 0, height: 2)
        button.layer.shadowRadius = 4
        button.layer.shadowOpacity = 0.3
        return button
    }()
    
     var temperatureLabel: UILabel = {
        let label = UILabel()
        label.textAlignment = .center
        label.text = ""
        label.textColor = .white
        label.font = .systemFont(ofSize: 50, weight: .light)
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
     var weatherLabel: UILabel = {
        let label = UILabel()
        label.textAlignment = .center
        label.text = ""
        label.textColor = .white
        label.font = .systemFont(ofSize: 30, weight: .thin)
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
     var locationLabel: UILabel = {
        let label = UILabel()
        label.textAlignment = .center
        label.textColor = .white
        label.text = ""
        label.font = .systemFont(ofSize: 30, weight: .thin)
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
  var humidityLabel: UILabel = {
        let label = UILabel()
        label.textAlignment = .center
        label.textColor = .white
        label.text = ""
        label.font = .systemFont(ofSize: 13, weight: .thin)
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
     var windLabel: UILabel = {
        let label = UILabel()
        label.textAlignment = .center
        label.textColor = .white
        label.text = ""
        label.font = .systemFont(ofSize: 13, weight: .thin)
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
     var pressureLabel: UILabel = {
        let label = UILabel()
        label.textAlignment = .center
        label.textColor = .white
        label.text = ""
        label.font = .systemFont(ofSize: 13, weight: .thin)
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
     var imageView: UIImageView = {
        let imageView = UIImageView()
        imageView.image = UIImage(named: "")
        imageView.contentMode = .scaleAspectFit
        imageView.translatesAutoresizingMaskIntoConstraints = false
        return imageView
    }()
    
     var stackView: UIStackView = {
        let stackView = UIStackView()
        stackView.axis = .vertical
        stackView.distribution = .equalSpacing
        stackView.translatesAutoresizingMaskIntoConstraints = false
        stackView.spacing = 5
        stackView.alignment = .center
        return stackView
    }()
    
     var weatherDetailsStackView: UIStackView = {
        let stackView = UIStackView()
        stackView.axis = .horizontal
        stackView.distribution = .equalSpacing
        stackView.translatesAutoresizingMaskIntoConstraints = false
//        stackView.spacing = 8
        stackView.alignment = .center
        return stackView
    }()
    
     var collectionView: UICollectionView = {
        let layout = UICollectionViewFlowLayout()
        layout.scrollDirection = .horizontal
        layout.minimumLineSpacing = 10
        let view = UICollectionView(frame: .zero, collectionViewLayout: layout)
        view.backgroundColor = .clear
        layout.itemSize = CGSize(width: 80, height: 80)
        view.register(WeatherCell.self, forCellWithReuseIdentifier: "WeatherCell")
        view.translatesAutoresizingMaskIntoConstraints = false
        return view
    }()
    
     var weatherData: [HourlyWeatherUI] = [
        HourlyWeatherUI(time: "Сейчас", temperature: "25°", iconName: "sun1"),
        HourlyWeatherUI(time: "13:00", temperature: "26°", iconName: "sun1"),
        HourlyWeatherUI(time: "14:00", temperature: "27°", iconName: "sun1"),
        HourlyWeatherUI(time: "15:00", temperature: "26°", iconName: "cloud1"),
        HourlyWeatherUI(time: "16:00", temperature: "25°", iconName: "cloud1"),
        HourlyWeatherUI(time: "17:00", temperature: "24°", iconName: "rain1"),
        HourlyWeatherUI(time: "18:00", temperature: "23°", iconName: "rain1"),
        HourlyWeatherUI(time: "19:00", temperature: "22°", iconName: "cloud1")
    ]
    
    override init(frame: CGRect) {
        super.init(frame: frame)
        
        setupUI()
        setupConstraints()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
     func setupUI() {
        backgroundColor = .systemBlue
        contentView.addSubview(searchButton)
        scrollView.backgroundColor = .systemBlue
        contentView.backgroundColor = .systemBlue
        
        addSubview(scrollView)
        scrollView.addSubview(contentView)
        
        contentView.addSubview(imageView)
        contentView.addSubview(stackView)
        contentView.addSubview(weatherDetailsStackView)
        contentView.addSubview(collectionView)
        
        stackView.addArrangedSubview(temperatureLabel)
        stackView.addArrangedSubview(weatherLabel)
        stackView.addArrangedSubview(locationLabel)
        
        weatherDetailsStackView.addArrangedSubview(windLabel)
        weatherDetailsStackView.addArrangedSubview(humidityLabel)
        weatherDetailsStackView.addArrangedSubview(pressureLabel)
        
        scrollView.translatesAutoresizingMaskIntoConstraints = false
        contentView.translatesAutoresizingMaskIntoConstraints = false
    }
    
     func setupConstraints() {
        NSLayoutConstraint.activate([
            scrollView.topAnchor.constraint(equalTo: safeAreaLayoutGuide.topAnchor),
            scrollView.leadingAnchor.constraint(equalTo: leadingAnchor),
            scrollView.trailingAnchor.constraint(equalTo: trailingAnchor),
            scrollView.bottomAnchor.constraint(equalTo: bottomAnchor),
            
            contentView.topAnchor.constraint(equalTo: scrollView.topAnchor),
            contentView.leadingAnchor.constraint(equalTo: scrollView.leadingAnchor),
            contentView.trailingAnchor.constraint(equalTo: scrollView.trailingAnchor),
            contentView.bottomAnchor.constraint(equalTo: scrollView.bottomAnchor),
            contentView.widthAnchor.constraint(equalTo: scrollView.widthAnchor),
            
            imageView.topAnchor.constraint(equalTo: contentView.topAnchor, constant: 35),
            imageView.centerXAnchor.constraint(equalTo: contentView.centerXAnchor),
            imageView.widthAnchor.constraint(equalToConstant: 150),
            imageView.heightAnchor.constraint(equalToConstant: 150),
            
            stackView.topAnchor.constraint(equalTo: imageView.bottomAnchor, constant: 20),
            stackView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
            stackView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -20),
            
            weatherDetailsStackView.topAnchor.constraint(equalTo: stackView.bottomAnchor, constant: 30),
            weatherDetailsStackView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 20),
            weatherDetailsStackView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -20),
            
            collectionView.topAnchor.constraint(equalTo: weatherDetailsStackView.bottomAnchor, constant: 60),
            collectionView.leadingAnchor.constraint(equalTo: contentView.leadingAnchor, constant: 10),
            collectionView.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -10),
            collectionView.heightAnchor.constraint(equalToConstant: 100),
            collectionView.bottomAnchor.constraint(equalTo: contentView.bottomAnchor, constant: -20),
            
            searchButton.bottomAnchor.constraint(equalTo: imageView.topAnchor, constant: -1),
            searchButton.trailingAnchor.constraint(equalTo: contentView.trailingAnchor, constant: -20),
        ])
    }
    
}
