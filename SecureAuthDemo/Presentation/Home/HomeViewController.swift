//
//  HomeViewController.swift
//  SecureAuthDemo
//
//  Created by gokul gokul on 24/12/25.
//

import UIKit

class HomeViewController: UIViewController {
    
    private let authUseCase: AuthUseCase
    
    private let titleLabel: UILabel = {
        let label = UILabel()
        label.text = "Welcome 🎉"
        label.font = .systemFont(ofSize: 24, weight: .bold)
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    private let logoutButton: UIButton = {
        let bt = UIButton(type: .system)
        bt.setTitle("Logout", for: .normal)
        bt.translatesAutoresizingMaskIntoConstraints = false
        return bt
    }()
    
    
    init(authUseCase: AuthUseCase) {
        self.authUseCase = authUseCase
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground
        setUpUI()
    }
    
    private func setUpUI() {
        
        view.addSubview(titleLabel)
        view.addSubview(logoutButton)
        
        NSLayoutConstraint.activate([
            titleLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            titleLabel.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            
            logoutButton.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            logoutButton.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 24)
        ])
        
        logoutButton.addTarget(
            self,
            action: #selector(logout),
            for: .touchUpInside
        )
        
    }
    
    @objc private func logout() {
        authUseCase.logout()
        navigateToLogin()
    }
    
    private func navigateToLogin() {
        let loginVc = LoginViewController(
            authUseCase: authUseCase
        )
        view.window?.rootViewController = loginVc
    }
    
}
