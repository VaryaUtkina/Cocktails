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
                name: "Bloody mary"
            ),
            Cocktail(
                ingredients: [
                    "1 oz (30 ml) cognac",
                    "1 oz (30 ml) coffee liqueur (e.g., Kahlúa)",
                    "1 tbsp Nutella",
                    "1 oz (30 ml) fresh espresso (or strong brewed coffee)",
                    "1 oz (30 ml) heavy cream or milk",
                    "Ice (optional)",
                    "Whipped cream & cocoa powder (for garnish)"
                ],
                instructions: "Blend all ingredients (except garnish) with ice until smooth, then pour into a glass and top with whipped cream and a dusting of cocoa powder. Enjoy chilled!",
                name: "Nutella and Cognac Coffee Cocktail"
            ),
            Cocktail(
                ingredients: [
                    "2 oz (60 ml) gin or vodka",
                    "1.5 oz (45 ml) rhubarb cordial (from the Easy Rhubarb Cordial recipe)",
                    "0.5 oz (15 ml) fresh lemon juice",
                    "Soda water or prosecco (to top up)",
                    "Ice",
                    "Garnish: fresh rhubarb slice, mint sprig, or lemon twist"
                ],
                instructions: "Shake gin/vodka, rhubarb cordial, and lemon juice with ice, then strain into a glass over fresh ice. Top with soda water or prosecco, stir gently, and garnish.",
                name: "Easy rhubarb cordial"
            ),
            Cocktail(
                ingredients: [
                    "8 oz (240 ml) gin",
                    "8 oz (240 ml) sweet vermouth",
                    "8 oz (240 ml) Campari",
                    "2 oz (60 ml) dark crème de cacao (or chocolate liqueur)",
                    "1 oz (30 ml) fresh orange juice (or orange liqueur like Cointreau for extra depth)",
                    "2-3 strips of orange zest (for infusion)",
                    "1 small piece of dark chocolate (70% or higher, for garnish)"
                ],
                instructions: """
                1. Combine gin, vermouth, Campari, crème de cacao, and orange juice in a large bottle or jar.
                2. Add orange zest, seal, and let infuse in the fridge for 24 hours (remove zest after to avoid bitterness).
                3. To serve, pour over large ice cubes, stir gently, and garnish with a dark chocolate piece & fresh orange twist.
                """,
                name: "Bottled chocolate orange negroni"
            ),
            Cocktail(
                ingredients: [
                    "2 oz (60 ml) gin (preferably a floral or citrus-forward brand)",
                    "0.5 oz (15 ml) dry vermouth",
                    "0.75 oz (22 ml) pickled blackberry syrup (see below)",
                    "0.25 oz (7 ml) lemon juice (for balance)",
                    "3-4 pickled blackberries (for garnish + muddling)",
                    "Optional: Dash of black pepper or thyme sprig (for herbal depth)"
                ],
                instructions: """
                Pickled Blackberry Syrup (make ahead):
                Simmer 1 cup blackberries, 1/2 cup sugar, 1/2 cup apple cider vinegar, 1/2 cup water, 1 tsp whole peppercorns, and 1 star anise for 10 mins. Strain and cool.
                
                Instructions:
                1. Muddle 2 pickled blackberries in a shaker.
                2. Add gin, vermouth, pickled syrup, lemon juice, and ice. Shake hard.
                3. Double-strain into a chilled coupe glass.
                4. Garnish with skewered pickled blackberries and a thyme sprig or black pepper grind.
                """,
                name: "Pickled bramble martini"
            ),
            Cocktail(
                ingredients: [
                    "1 bottle (750ml) dry red wine (Tempranillo or Garnacha work well)",
                    "1/2 cup (120ml) brandy or orange liqueur (Cointreau/Grand Marnier)",
                    "1/4 cup (60ml) honey or maple syrup (adjust to taste)",
                    "1 orange, sliced (peel-on for bitterness)",
                    "1 apple, thinly sliced",
                    "1 cinnamon stick",
                    "2 star anise pods",
                    "1 cup (240ml) sparkling water or ginger beer (added last, for fizz)",
                    "Optional: 1/2 cup pomegranate seeds or blackberries"
                ],
                instructions: """
                1. In a large pitcher, combine wine, brandy, honey, orange, apple, cinnamon, and star anise.
                2. Stir well, then refrigerate for at least 4 hours (overnight for deeper spice infusion).
                3. Before serving, add sparkling water/ginger beer and ice.
                4. Garnish with extra cinnamon sticks and citrus slices.
                
                Pro Tip: For a stronger kick, add 2 oz spiced rum or steep the wine with 1 black tea bag for 10 mins before mixing.
                """,
                name: "Sangria"
            ),
            Cocktail(
                ingredients: [
                    "2 oz (60ml) shochu (or vodka for a cleaner taste)",
                    "1 oz (30ml) yuzu juice (fresh or bottled; sub ½ lemon + ½ lime if unavailable)",
                    "0.5 oz (15ml) honey syrup (1:1 honey:water)",
                    "3 oz (90ml) chilled sparkling water",
                    "1 dash saline solution (or pinch sea salt)",
                    "1 small pinch activated charcoal (for the \"inky sea\" effect. Optional)",
                    "Garnish: Lemon twist + smoke-filled glass (using hickory or sea salt smoke)"
                ],
                instructions: """
                1. Smoke the glass: Invert a rocks glass over wood smoke for 10 secs (or use a smoke gun).
                2. In a shaker, combine shochu, yuzu juice, honey syrup, and saline. Shake with ice.
                3. Add activated charcoal to the glass (if using), then strain in the mix.
                4. Top with sparkling water, causing the charcoal to swirl like "dark waves."
                5. Garnish with a lemon twist (express oils over drink).
                """,
                name: "Umibozu yuzu cocktail"
            ),
            Cocktail(
                ingredients: [
                    "2 oz (60 ml) chilled limoncello (homemade or store-bought)",
                    "3 oz (90 ml) dry prosecco (or other sparkling wine)",
                    "1 oz (30 ml) soda water",
                    "2 dashes orange bitters (optional, for depth)",
                    "Garnish: Lemon wheel + fresh rosemary sprig (or basil leaf)"
                ],
                instructions: """
                1. Fill a wine glass or large coupe with ice.
                2. Pour in limoncello, then top with prosecco and soda water.
                3. Add orange bitters (if using) and stir gently.
                4. Garnish with a lemon wheel and rosemary (lightly clap the herb to release aroma).
                """,
                name: "Limoncello spritz"
            )
        ]
    }
}
