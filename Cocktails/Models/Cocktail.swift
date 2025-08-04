//
//  Cocktail.swift
//  Cocktails
//
//  Created by Варвара Уткина on 04.08.2025.
//

import Foundation

struct Cocktail: Decodable {
    let ingredients: [String]
    let instructions: String
    let name: String
}

extension Cocktail {
    static func getCocktails() -> [Cocktail] {
        [
            Cocktail(
                ingredients: [
                    "4.5 cl (3 parts) vodka",
                    "9 cl (6 parts) Tomato juice",
                    "1.5 cl (1 part) Lemon juice",
                    "2 to 3 dashes of Worcestershire Sauce",
                    "Tabasco sauce",
                    "Celery salt",
                    "Black pepper"
                ],
                instructions: "Stirring gently, pour all ingredients into highball glass. Garnish.",
                name: "bloody mary"
            ),
            Cocktail(
                ingredients: [
                    "4.5 cl (3 parts) vodka",
                    "9 cl (6 parts) Tomato juice",
                    "1.5 cl (1 part) Lemon juice",
                    "2 to 3 dashes of Worcestershire Sauce",
                    "Tabasco sauce",
                    "Celery salt",
                    "Black pepper"
                ],
                instructions: "Stirring gently, pour all ingredients into highball glass. Garnish.",
                name: "bloody mary"
            )
        ]
    }
}
