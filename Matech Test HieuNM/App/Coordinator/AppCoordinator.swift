//
//  AppCoordinator.swift
//  Matech Test HieuNM
//
//  Created by Nguyễn Minh Hiếu on 2/12/25.
//

import UIKit
protocol Coordinator {
    var navigationController: UINavigationController { get set }
    func start()
}

class AppCoordinator: Coordinator {
    var navigationController: UINavigationController
    private var window: UIWindow?

    init(window: UIWindow) {
        self.window = window
        self.navigationController = UINavigationController()
    }

    func start() {
        let viewController = ViewController()
        viewController.coordinator = self
        navigationController.viewControllers = [viewController]

        if let window = window {
            window.rootViewController = navigationController
            window.makeKeyAndVisible()
        } else {
            print("Window is nil!")
        }
    }
    
    func goToDeviceInfo() {
        let deviceInfoVC = DeviceInfoViewController()
        navigationController.pushViewController(deviceInfoVC, animated: true)
    }
    
    func goToUserList() {
        let userListVC = UserListViewController()
        navigationController.pushViewController(userListVC, animated: true)
    }
}
