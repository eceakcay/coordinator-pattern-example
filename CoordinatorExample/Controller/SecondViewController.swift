//
//  SecondViewController.swift
//  CoordinatorExample
//
//  Created by Ece Akcay on 30.06.2026.
//

import UIKit

final class SecondViewController: UIViewController {
    
    var onPresentThird: (() -> Void)?
    
    private let stackView: UIStackView = {
        let stackView = UIStackView()
        stackView.axis = .vertical
        return stackView
    }()
    
    private let label: UILabel = {
        let label = UILabel()
        label.text = "Second ViewController"
        label.textAlignment = .center
        return label
    }()
    
    private let presentThirdbutton: UIButton = {
        let button = UIButton()
        button.backgroundColor = .red
        button.setTitle("Present Third", for: .normal)
        button.addTarget(nil, action: #selector(toThird), for: .touchUpInside)
        return button
    }()
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupViews()
    }
    
    private func setupViews() {
        view.backgroundColor = .white
        view.addSubview(stackView)
        
        stackView.addArrangedSubview(label)
        stackView.addArrangedSubview(presentThirdbutton)
        stackView.frame = CGRect(origin: .zero, size: CGSize(width: 400, height: 100))
        stackView.center = view.center
        
    }
    
    @objc func toThird(_ sender: UIButton) {
        onPresentThird?()
    }
}
