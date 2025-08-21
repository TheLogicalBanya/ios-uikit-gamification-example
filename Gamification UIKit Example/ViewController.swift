//
//  ViewController.swift
//  Gamification UIKit Example
//
//  Created by Rushit Rakhasiya on 22/02/24.
//

import UIKit
import Gamification

class ViewController: UIViewController {

    override func viewDidLoad() {
        super.viewDidLoad()
        
        Gamification.shared.configure(
            clientID: "demo",
            key: "demo",
            userID: "100031",
            username: "TheLogicalBanya",
            keyString: "bR5z6*r$00p#Eno__odrEgeW",
            baseURL: "https://thelogicalbanya.com/popupdemo/dashboard.php"
        )
    }

    @IBAction private func push(_ sender: UIButton) {
        guard
            let vc = try? Gamification.shared.webViewController()
        else { return }
        
        navigationController?.pushViewController(vc, animated: true)
    }
    
    @IBAction private func present(_ sender: UIButton) {
        guard
            let vc = try? Gamification.shared.webViewController()
        else { return }
        
        present(vc, animated: true)
    }

}
