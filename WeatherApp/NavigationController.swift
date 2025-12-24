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
        
//        self.showWeather(withTemperature: 20, forLocation: "Бишкек") {
//            print("Did request refresh")
//        }
        
        self.showProcessScreen(withMessage: "Hello! MAN it is new changes")
    }
    
    func showWeather(withTemperature temperature: Int, forLocation location: String, onRequestedRefresh: @escaping () -> Void) {
        guard let vc = self.storyboard?.instantiateViewController(withIdentifier: "WeatherViewController") as? WeatherViewController else {
            return
        }
        
        let _ = vc.view
        vc.location = location
        vc.temperature = temperature
        vc.didRequestRefresh = onRequestedRefresh
        self.viewControllers = [vc]
    }
    
    func showProcessScreen(withMessage message: String) {
        guard let vc = self.storyboard?.instantiateViewController(withIdentifier: "ProcessViewController") as? ProcessViewController else {
            return
        }
        
        let _ = vc.view
        vc.message = message
        self.viewControllers = [vc]
    }
}
