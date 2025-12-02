//
//  ViewController.swift
//  Matech Test HieuNM
//
//  Created by Nguyễn Minh Hiếu on 2/12/25.
//

import UIKit
class ViewController: UIViewController {
    var coordinator: AppCoordinator?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        title = "MATECHMOBILE Test"
        view.backgroundColor = .white
        let button1 = UIButton(type: .system)
        button1.setTitle("Test 1", for: .normal)
        button1.translatesAutoresizingMaskIntoConstraints = false
        button1.addTarget(self, action: #selector(tapToTest1(_:)), for: .touchUpInside)
        view.addSubview(button1)
        
        let button2 = UIButton(type: .system)
        button2.setTitle("Test 2", for: .normal)
        button2.translatesAutoresizingMaskIntoConstraints = false
        button2.addTarget(self, action: #selector(tapToTest2(_:)), for: .touchUpInside)
        view.addSubview(button2)
        
        NSLayoutConstraint.activate([
            button1.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            button1.centerYAnchor.constraint(equalTo: view.centerYAnchor, constant: -20)
        ])     
        NSLayoutConstraint.activate([
            button2.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            button2.topAnchor.constraint(equalTo: button1.bottomAnchor, constant: 20)
        ])
    }

    @objc func tapToTest1(_ sender: Any) {
        coordinator?.goToDeviceInfo()
    }
    
    @objc func tapToTest2(_ sender: Any) {
        coordinator?.goToUserList()
    }
}


