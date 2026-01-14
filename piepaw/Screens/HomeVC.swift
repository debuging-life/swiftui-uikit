//
//  HomeVC.swift
//  piepaw
//
//  Created by Pardip Bhatti on 13/01/26.
//

import UIKit
import SwiftUI

class HomeVC: UIViewController {

    override func viewDidLoad() {
        super.viewDidLoad()

        view.backgroundColor = .blue
        addOnboardingView()
    }
    
    init() {
        super.init(nibName: nil, bundle: nil)
        
        addOnboardingView()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    func addOnboardingView() {
        let onboardingView = RootView(loginTapped: {
            self.navigateToLogin()
        })
        let hostView = UIHostingController(rootView: onboardingView)
    
        addChild(hostView)
        view.addSubview(hostView.view)
        
        hostView.view.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            hostView.view.topAnchor.constraint(equalTo: view.topAnchor),
            hostView.view.bottomAnchor.constraint(equalTo: view.bottomAnchor),
            hostView.view.leadingAnchor.constraint(equalTo: view.leadingAnchor),
            hostView.view.trailingAnchor.constraint(equalTo: view.trailingAnchor)
        ])
        
        hostView.didMove(toParent: self)
    }
    
    func navigateToLogin() {
        let loginVC = LoginVC()
        self.navigationController?.pushViewController(loginVC, animated: true)
    }
}
