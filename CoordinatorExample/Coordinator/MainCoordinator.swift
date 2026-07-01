//
//  MainCoordinator.swift
//  CoordinatorExample
//
//  Created by Ece Akcay on 1.07.2026.
//

///tüm coordinator yapısının yönetildiği sınıf
import Foundation
import UIKit

final class MainCoordinator: Coordinator {
    var navigationController: UINavigationController
    
    init(navigationController: UINavigationController) {
        self.navigationController = navigationController
    }
    
    // Uygulama ilk açıldığında çalışacak olan yer
    func start() {
        let firstVC = FirstViewController()
        
        // FirstVC içindeki butona basılınca ne olacağını burada tanımlıyoruz
        firstVC.onPushSecond = { [weak self] in
            self?.showSecondViewController()
        }
        
        navigationController.pushViewController(firstVC, animated: false)
    }
    
    func showSecondViewController() {
    let secondVC = SecondViewController()
        
        secondVC.onPresentThird = { [weak self] in
            self?.showThirdViewController()
        }
        
        navigationController.pushViewController(secondVC, animated: true)
    }
    
    func showThirdViewController() {
        let thirdVC = ThirdViewController()
        
        thirdVC.goOnBack = { [weak self] in
            self?.navigationController.popViewController(animated: true)
        }
        
        navigationController.pushViewController(thirdVC, animated: true)
    }
}
