//
//  UIFont +.swift
//  Cocktails
//
//  Created by Варвара Уткина on 04.08.2025.
//

import UIKit

extension UIFont {
    static func playWrite(size: CGFloat) -> UIFont {
        let nameFont = "PlaywriteAUNSW-Regular"
        
        guard let font = UIFont(name: nameFont, size: size) else {
            assertionFailure("Шрифт \(nameFont) не найден. Добавьте его в проект и Info.plist")
            return UIFont.systemFont(ofSize: size, weight: .regular)
        }
        return font
    }
}
