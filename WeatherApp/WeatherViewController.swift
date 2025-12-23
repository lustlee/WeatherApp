//
//  WeatherViewController.swift
//  WeatherApp
//
//  Created by Ramazan Tokoshev on 23/12/25.
//

import Foundation
import UIKit

class WeatherViewController : UIViewController {
    
    var location: String? {
        didSet {
            guard let location = self.location else { return }
            self.locationLabel.text = location
        }
    }
    
    @IBOutlet private var locationLabel: UILabel!
    
    var temperature: Int? {
        didSet {
            guard let temperature = self.temperature else { return }
            self.temperatureLabel.text = "\(temperature)°C"
        }
    }
    
    @IBOutlet private var temperatureLabel: UILabel!
    
    @IBAction func didTapRefreshButton(_ sender: Any) {
        self.didRequestRefresh?()
    }
    
    var didRequestRefresh: (() -> Void)?
}
