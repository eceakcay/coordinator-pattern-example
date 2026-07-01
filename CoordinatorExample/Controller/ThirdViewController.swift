//
//  ThirdViewController.swift
//  CoordinatorExample
//
//  Created by Ece Akcay on 30.06.2026.
//

import UIKit

final class ThirdViewController: UIViewController {
    
    var goOnBack: (() -> Void)?

    private let stackView: UIStackView = {
        let stackView = UIStackView()
        stackView.axis = .vertical
        return stackView
    }()
    
    private let label: UILabel = {
        let label = UILabel()
        label.text = "Third ViewController"
        label.translatesAutoresizingMaskIntoConstraints = false
        label.textAlignment = .center
        return label
    }()
    
    private let backButton: UIButton = {
        let button = UIButton()
        button.backgroundColor = .red
        button.setTitle("Back", for: .normal)
        button.addTarget(nil, action: #selector(goBack), for: .touchUpInside)
        button.translatesAutoresizingMaskIntoConstraints = false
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
        stackView.addArrangedSubview(backButton)
        stackView.frame = CGRect(origin: .zero, size: CGSize(width: 400, height: 100))
        stackView.center = view.center
    }
    
    @objc func goBack(_ sender: UIButton) {
        goOnBack?()
    }
}
