//
//  Coordinator.swift
//  CoordinatorExample
//
//  Created by Ece Akcay on 30.06.2026.
//

///tüm koordinatörlerin uyması gereken temel bir kural (protokol) seti
import UIKit

protocol Coordinator: AnyObject {
    
    var navigationController: UINavigationController { get set}
    func start()
    
    
    
}
