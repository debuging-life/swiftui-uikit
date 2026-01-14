//
//  LoginVC.swift
//  piepaw
//
//  Created by Pardip Bhatti on 13/01/26.
//

import UIKit

class LoginVC: UIViewController {
    
    var uiImageView: UIImageView = {
      let imageView = UIImageView()
        imageView.image = UIImage(resource: .getStarted)
        imageView.contentMode = .scaleAspectFill
        return imageView
    }()
    
    var topView = UIView()
    
    var logoView: UIImageView = {
        let imageView = UIImageView()
        imageView.image = UIImage(resource: .logoPet)
        return imageView
    }()
    
    let titleLabel: UILabel = {
        let label = UILabel()
        label.text = "ADOPT WITH US"
        label.font = UIFont.systemFont(ofSize: 32, weight: .black)
        label.textColor = .black
        return label
    }()
    
    let descLabel: UILabel = {
        let label = UILabel()
        label.text = "Discover healthy, verified pets from trusted sellers."
        label.font = UIFont.systemFont(ofSize: 18, weight: .regular)
        label.textAlignment = .center
        label.numberOfLines = 0
        label.textColor = .black
        return label
    }()
    
    let loginButton: UIButton = {
        let button = UIButton()
        button.setTitle("Sign in to continue", for: .normal)
        button.setTitleColor(.white, for: .normal)
        button.backgroundColor = .loginButton
        button.layer.cornerRadius = 10
        return button
    }()

    override func viewDidLoad() {
        super.viewDidLoad()

        // Do any additional setup after loading the view.
        view.backgroundColor = .blue
        configureBG()
        configureTopView()
        createLoginButton()
    }
    
    func configureBG() {
        view.addSubview(uiImageView)
        uiImageView.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            uiImageView.topAnchor.constraint(equalTo: view.topAnchor),
            uiImageView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            uiImageView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            uiImageView.bottomAnchor.constraint(equalTo: view.bottomAnchor)
        ])
    }
    
    func configureTopView() {
        view.addSubview(topView)
        topView.translatesAutoresizingMaskIntoConstraints = false
        
        topView.addSubview(logoView)
        topView.addSubview(titleLabel)
        topView.addSubview(descLabel)

        logoView.translatesAutoresizingMaskIntoConstraints = false
        titleLabel.translatesAutoresizingMaskIntoConstraints = false
        descLabel.translatesAutoresizingMaskIntoConstraints = false
      
        NSLayoutConstraint.activate([
            topView.topAnchor.constraint(equalTo: view.topAnchor),
            topView.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            topView.trailingAnchor.constraint(equalTo: view.trailingAnchor),
            
            logoView.topAnchor.constraint(equalTo: topView.topAnchor, constant: 100),
            logoView.centerXAnchor.constraint(equalTo: topView.centerXAnchor),
            logoView.widthAnchor.constraint(equalToConstant: 80),
            logoView.heightAnchor.constraint(equalToConstant: 80),
            
            titleLabel.topAnchor.constraint(equalTo: logoView.bottomAnchor, constant: 16),
            titleLabel.centerXAnchor.constraint(equalTo: topView.centerXAnchor),
            
            descLabel.topAnchor.constraint(equalTo: titleLabel.bottomAnchor, constant: 16),
            descLabel.centerXAnchor.constraint(equalTo: topView.centerXAnchor),
            descLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 8),
            descLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -8),
        ])
    }
    
    func createLoginButton() {
        view.addSubview(loginButton)
        loginButton.translatesAutoresizingMaskIntoConstraints = false
        loginButton.addTarget(self, action: #selector(loginButtonTapped),for: .touchUpInside)
        
        NSLayoutConstraint.activate([
            loginButton.bottomAnchor.constraint(equalTo: view.bottomAnchor, constant: -50),
            loginButton.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            loginButton.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            loginButton.heightAnchor.constraint(equalToConstant: 50)
        ])
    }
    
    @objc func loginButtonTapped() {
        print("Siging in...")
    }
}

#Preview {
    LoginVC()
}
