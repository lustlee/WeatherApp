//
//  ProcessViewController.swift
//  WeatherApp
//
//  Created by Ramazan Tokoshev on 23/12/25.
//

import Foundation
import UIKit

class ProcessViewController : UIViewController {
    
    @IBOutlet private var messageLabel: UILabel!
    
    var message: String? {
        didSet {
            guard let message = self.message else { return }
            self.messageLabel.text = message
        }
    }
}
