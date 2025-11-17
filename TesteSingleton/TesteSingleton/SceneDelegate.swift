//
//  SceneDelegate.swift
//  TesteSingleton
//
//  Created by Gustavo Souto Pereira on 17/11/25.
//

import UIKit

class SceneDelegate: UIResponder, UIWindowSceneDelegate {

    var window: UIWindow?

    func scene(_ scene: UIScene, willConnectTo session: UISceneSession, options connectionOptions: UIScene.ConnectionOptions) {
        
        guard let windowScene = (scene as? UIWindowScene) else { return }
        
        // 1. Criar uma nova UIWindow usando a UIWindowScene.
        let window = UIWindow(windowScene: windowScene)
        
        // 2. Instanciar sua ViewController inicial (por exemplo, ViewController()).
        let initialViewController = ViewController()
        
        // Opcional, mas recomendado: Se você quiser usar uma NavigationController
        // let initialViewController = UINavigationController(rootViewController: ViewController())

        // 3. Definir a ViewController inicial como a rootViewController da janela.
        window.rootViewController = initialViewController
        
        // 4. Tornar a janela visível.
        window.makeKeyAndVisible()
        
        // 5. Armazenar a referência da janela.
        self.window = window
    }

    func sceneDidDisconnect(_ scene: UIScene) {
        // Called as the scene is being released by the system.
        // This occurs shortly after the scene enters the background, or when its session is discarded.
        // Release any resources associated with this scene that can be re-created the next time the scene connects.
        // The scene may re-connect later, as its session was not necessarily discarded (see `application:didDiscardSceneSessions` instead).
    }

    func sceneDidBecomeActive(_ scene: UIScene) {
        // Called when the scene has moved from an inactive state to an active state.
        // Use this method to restart any tasks that were paused (or not yet started) when the scene was inactive.
    }

    func sceneWillResignActive(_ scene: UIScene) {
        // Called when the scene will move from an active state to an inactive state.
        // This may occur due to temporary interruptions (ex. an incoming phone call).
    }

    func sceneWillEnterForeground(_ scene: UIScene) {
        // Called as the scene transitions from the background to the foreground.
        // Use this method to undo the changes made on entering the background.
    }

    func sceneDidEnterBackground(_ scene: UIScene) {
        // Called as the scene transitions from the foreground to the background.
        // Use this method to save data, release shared resources, and store enough scene-specific state information
        // to restore the scene back to its current state.
    }


}

