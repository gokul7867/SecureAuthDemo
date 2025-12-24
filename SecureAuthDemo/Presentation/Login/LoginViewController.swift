//
//  LoginViewController.swift
//  SecureAuthDemo
//
//  Created by gokul gokul on 24/12/25.
//

import UIKit

class LoginViewController: UIViewController {
    
    private let viewModel: LoginViewModel
    private let authUseCase: AuthUseCase
    
    private let emailTextField: UITextField = {
        let tf = UITextField()
        tf.placeholder = "Email"
        tf.borderStyle = .roundedRect
        tf.autocapitalizationType = .none
        tf.translatesAutoresizingMaskIntoConstraints = false
        return tf
    }()
    
    private let passwordTextField: UITextField = {
        let tf = UITextField()
        tf.placeholder = "Password"
        tf.borderStyle = .roundedRect
        tf.isSecureTextEntry = true
        tf.translatesAutoresizingMaskIntoConstraints = false
        return tf
    }()
    
    private let loginButton: UIButton = {
        let bt = UIButton(type: .system)
        bt.setTitle("Login", for: .normal)
        bt.translatesAutoresizingMaskIntoConstraints = false
        return bt
    }()
    
    private let biometricButton: UIButton = {
        let btn = UIButton(type: .system)
        btn.setTitle("Login with FaceID/TouchID", for: .normal)
        btn.translatesAutoresizingMaskIntoConstraints = false
        btn.isHidden = true
        return btn
    }()
    
    init(authUseCase: AuthUseCase) {
        self.authUseCase = authUseCase
        self.viewModel = LoginViewModel(authUseCase: authUseCase)
        super.init(nibName: nil, bundle: nil)
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground
        setupUI()
        bindViewModel()
        NotificationCenter.default.addObserver(
            self,
            selector: #selector(appDidBecomeActive),
            name: UIApplication.didBecomeActiveNotification,
            object: nil
        )
    }
    
    @objc private func appDidBecomeActive() {
        viewModel.checkBiometricAvailability()
    }
    
    private func setupUI() {
        view.addSubview(emailTextField)
        view.addSubview(passwordTextField)
        view.addSubview(loginButton)
        view.addSubview(biometricButton)
        
        NSLayoutConstraint.activate([
            emailTextField.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            emailTextField.centerYAnchor.constraint(equalTo: view.centerYAnchor, constant: -40),
            emailTextField.widthAnchor.constraint(equalToConstant: 250),
            
            passwordTextField.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            passwordTextField.topAnchor.constraint(equalTo: emailTextField.bottomAnchor, constant: 16),
            passwordTextField.widthAnchor.constraint(equalToConstant: 250),
            
            loginButton.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            loginButton.topAnchor.constraint(equalTo: passwordTextField.bottomAnchor, constant: 24),
            
            biometricButton.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            biometricButton.topAnchor.constraint(equalTo: loginButton.bottomAnchor, constant: 16),
            biometricButton.heightAnchor.constraint(equalToConstant: 44)
        ])
        
        loginButton.addTarget(
            self,
            action: #selector(loginTapped),
            for: .touchUpInside
        )
        
        biometricButton.addTarget(
            self,
            action: #selector(biometricTapped),
            for: .touchUpInside
        )
        
    }
    
    private func bindViewModel() {
        
        viewModel.onLoginSuccess = { [weak self] in
            self?.navigateToHome()
        }
        
        viewModel.onLoginFailure = { [weak self] message in
            self?.showAlert(message: message)
        }
        
        viewModel.showBiometricButton = { [weak self] shouldShow in
            self?.biometricButton.isHidden = !shouldShow
        }
    }
    
    @objc private func loginTapped(){
        let email = emailTextField.text ?? ""
        let password = passwordTextField.text ?? ""
        viewModel.login(
            email: email,
            password: password
        )
    }
    
    @objc private func biometricTapped(){
        Task { @MainActor in
            await viewModel.authenticateWithBioMetric()
        }
    }
    
    private func navigateToHome() {
        let homeVC = HomeViewController(authUseCase: authUseCase)
        view.window?.rootViewController = homeVC
    }
    
    private func showAlert(message: String) {
        let alert = UIAlertController(
            title: "Error",
            message: message,
            preferredStyle: .alert
        )
        alert.addAction(UIAlertAction(title: "Ok", style: .default))
        present(alert, animated: true)
    }
}
