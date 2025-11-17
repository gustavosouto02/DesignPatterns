//
//  ViewController.swift
//  TesteSingleton
//
//  Created by Gustavo Souto Pereira on 17/11/25.
//

import UIKit

class ViewController: UIViewController {

    let statusIcon = UIImageView()
    let toggleButton = UIButton(type: .system)
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        setupUI()
        
        // A View Controller se inscreve para a notificação de mudança de tema
        NotificationCenter.default.addObserver(
            self,
            selector: #selector(handleThemeChange(_:)),
            name: .themeDidChange,
            object: nil
        )
        
        // Aplica o tema inicial do Singleton
        applyTheme(themeName: SettingsManager.shared.currentTheme)
    }
    
    // Método é chamado quando a notificação é recebida
    @objc func handleThemeChange(_ notification: Notification) {
        if let theme = notification.userInfo?["theme"] as? String {
            applyTheme(themeName: theme)
        }
    }

    // 4. Lógica para aplicar a cor e o ícone baseada no nome do tema
    func applyTheme(themeName: String) {
        if themeName == "Dark" {
            view.backgroundColor = .black
            statusIcon.tintColor = .white
            statusIcon.image = UIImage(systemName: "moon.fill")
            toggleButton.setTitleColor(.white, for: .normal)
        } else {
            view.backgroundColor = .white
            statusIcon.tintColor = .black
            statusIcon.image = UIImage(systemName: "sun.max.fill")
            toggleButton.setTitleColor(.black, for: .normal)
        }
    }
    
    // usa o método de alternância do Singleton
    @objc func toggleThemeTapped() {
        // O Singleton gerencia a mudança de estado e dispara a notificação
        SettingsManager.shared.toggleTheme()
    }
    
    //  Remover o observador é crucial para evitar vazamentos de memória
    deinit {
        NotificationCenter.default.removeObserver(self, name: .themeDidChange, object: nil)
    }
    
    func setupUI() {
        // Ícone
        statusIcon.translatesAutoresizingMaskIntoConstraints = false
        statusIcon.contentMode = .scaleAspectFit
        statusIcon.preferredSymbolConfiguration = UIImage.SymbolConfiguration(pointSize: 80)
        view.addSubview(statusIcon)
        
        // Botão
        toggleButton.translatesAutoresizingMaskIntoConstraints = false
        toggleButton.setTitle("Alternar Tema", for: .normal)
        toggleButton.titleLabel?.font = .systemFont(ofSize: 20, weight: .bold)
        toggleButton.addTarget(self, action: #selector(toggleThemeTapped), for: .touchUpInside)
        view.addSubview(toggleButton)
        toggleButton.backgroundColor = .systemBlue
        toggleButton.layer.cornerRadius = 12
        
      
        // Constraints
        NSLayoutConstraint.activate([
            statusIcon.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            statusIcon.centerYAnchor.constraint(equalTo: view.centerYAnchor, constant: -50),
            statusIcon.widthAnchor.constraint(equalToConstant: 100),
            statusIcon.heightAnchor.constraint(equalToConstant: 100),
            
            toggleButton.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            toggleButton.topAnchor.constraint(equalTo: statusIcon.bottomAnchor, constant: 50)
        ])
    }
}

