//
//  SettingsManager.swift
//  ProjectWeather
//
//  Created by Ангелина Голубовская on 3.09.25.
//

import Foundation

enum Temperature: String {
    case celsius
    case fahrenheit
}


class SettingsModel {
    static let shared = SettingsModel()
    private init() {}
    
    private let temperatureKey = "temperature"
    private let nightModeKey = "nightMode"
    private let notificationsKey = "notifications"
    
    var temperature: Temperature {
        get {
            let value = UserDefaults.standard.string(forKey: temperatureKey) ?? Temperature.celsius.rawValue
            return Temperature(rawValue: value) ?? .celsius
        }
        set {
            UserDefaults.standard.set(newValue.rawValue, forKey: temperatureKey)
            notifyChange()
        }
    }
    
    
    var isNightMode: Bool {
        get {
            UserDefaults.standard.bool(forKey: nightModeKey)
        }
        set {
            UserDefaults.standard.set(newValue, forKey: nightModeKey)
            notifyChange()
        }
    }
    
    var notificationsEnabled: Bool {
        get {
            UserDefaults.standard.bool(forKey: notificationsKey)
        }
        set {
            UserDefaults.standard.set(newValue, forKey: notificationsKey)
            notifyChange()
        }
    }
    
    static let settingsChanged = Notification.Name("settingsChanged")
    
    private func notifyChange() {
        NotificationCenter.default.post(name: SettingsModel.settingsChanged, object: nil)
    }
}
