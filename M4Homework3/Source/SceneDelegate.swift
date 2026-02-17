//
//  SceneDelegate.swift
//  M4Homework3
//
//  Created by Oleg Konstantinov on 14.02.2026.
//

import UIKit

class SceneDelegate: UIResponder, UIWindowSceneDelegate {

    var window: UIWindow?


    func scene(_ scene: UIScene, willConnectTo session: UISceneSession, options connectionOptions: UIScene.ConnectionOptions) {
        guard let scene = (scene as? UIWindowScene) else { return }
        self.window = UIWindow(windowScene: scene)
        self.window?.rootViewController = UINavigationController(rootViewController: Assembly.createMainView())
        self.window?.makeKeyAndVisible()
    }

}

