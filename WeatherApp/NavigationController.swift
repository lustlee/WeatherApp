//
//  NavigationController.swift
//  WeatherApp
//
//  Created by Ramazan Tokoshev on 23/12/25.
//

import Foundation
import UIKit

class NavigationController : UINavigationController {
    
    override func viewWillAppear(_ animated: Bool) {
        super.viewWillAppear(animated)
        
        self.showWeather(withTemperature: 20, forLocation: "Бишкек")
    }
    
    func showWeather(withTemperature temperature: Int, forLocation location: String) {
        guard let vc = self.storyboard?.instantiateViewController(withIdentifier: "WeatherViewController") as? WeatherViewController else {
            return
        }
        let _ = vc.view
        vc.location = location
        vc.temperature = temperature
        self.viewControllers = [vc]
    }
}
