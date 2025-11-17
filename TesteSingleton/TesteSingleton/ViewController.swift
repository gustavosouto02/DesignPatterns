//
//  ViewController.swift
//  TesteSingleton
//
//  Created by Gustavo Souto Pereira on 17/11/25.
//

import UIKit

class ViewController: UIViewController {

    override func viewDidLoad() {
        super.viewDidLoad()

        let primaryButton = ButtonFactory.createButton(
            of: .primary,
            title: "Ação Principal"
        )
        self.view.addSubview(primaryButton)

        // Criando o botão secundário usando a Factory
        let secondaryButton = ButtonFactory.createButton(
            of: .secondary,
            title: "Cancelar"
        )
        self.view.addSubview(secondaryButton)

        NSLayoutConstraint.activate([
            primaryButton.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            primaryButton.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 50),
            primaryButton.widthAnchor.constraint(equalToConstant: 200),
            primaryButton.heightAnchor.constraint(equalToConstant: 44),

            secondaryButton.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            secondaryButton.topAnchor.constraint(equalTo: primaryButton.bottomAnchor,constant: 20),
            secondaryButton.widthAnchor.constraint(equalToConstant: 200),
            secondaryButton.heightAnchor.constraint(equalToConstant: 44),
        ])
    }
}
