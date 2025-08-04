//
//  ViewController.swift
//  Cocktails
//
//  Created by Варвара Уткина on 04.08.2025.
//

import UIKit

final class ViewController: UIViewController {

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .green
        NetworkManager.shared.fetchCocktails { string in
            print("Tread: \(Thread.current). Data: \(string)")
        }
    }


}

