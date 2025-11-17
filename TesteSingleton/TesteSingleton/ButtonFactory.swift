//
//  ButtonFactory.swift
//  TesteSingleton
//
//  Created by Gustavo Souto Pereira on 17/11/25.
//

import UIKit
import Foundation

enum ButtonType {
    case primary
    case secondary
}

class ButtonFactory {

    static func createButton(of type: ButtonType, title: String) -> UIButton {
        let button = UIButton(type: .system)

        switch type {
        case .primary:
            // Configuração específica do botão primário
            button.setTitle(title, for: .normal)
            button.backgroundColor = .systemBlue
            button.setTitleColor(.white, for: .normal)
            button.layer.cornerRadius = 8
            button.translatesAutoresizingMaskIntoConstraints = false 

        case .secondary:
            // Configuração específica do botão secundário
            button.setTitle(title, for: .normal)
            button.backgroundColor = .clear
            button.setTitleColor(.darkGray, for: .normal)
            button.layer.borderWidth = 1
            button.layer.borderColor = UIColor.lightGray.cgColor
            button.layer.cornerRadius = 8
            button.translatesAutoresizingMaskIntoConstraints = false
        }
        return button
    }
}
