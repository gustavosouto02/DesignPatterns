//
//  SettingsManager.swift
//  TesteSingleton
//
//  Created by Gustavo Souto Pereira on 17/11/25.
//O padrão Singleton garante que uma classe tenha apenas uma instância e fornece um ponto de acesso global a ela. É frequentemente usado para gerenciar recursos compartilhados, como configurações ou dados de sessão.


// Queremos ter um objeto que armazene uma configuração (um tema de cor) e que seja acessível de qualquer lugar, garantindo que seja sempre o mesmo objeto.

import Foundation
import UIKit

// Define o nome da Notificação de forma segura
extension Notification.Name {
    static let themeDidChange = Notification.Name("com.seuapp.themeDidChange")
}

class SettingsManager {
    
    static let shared = SettingsManager()

    // Inicializador privado
    private init() {
        print("SettingsManager inicializado uma vez.")
    }

    var currentTheme: String = "Light" {
        didSet {
            // Quando o tema muda, notificamos todos os Observadores
            NotificationCenter.default.post(
                name: .themeDidChange,
                object: nil,
                userInfo: ["theme": currentTheme] // Passa o novo tema como informação
            )
            print("Tema alterado para: \(currentTheme)")
        }
    }

    func changeTheme(to theme: String) {
        self.currentTheme = theme
    }
    
    // Método para alternar entre os temas
    func toggleTheme() {
        let newTheme = currentTheme == "Light" ? "Dark" : "Light"
        changeTheme(to: newTheme)
    }
}
