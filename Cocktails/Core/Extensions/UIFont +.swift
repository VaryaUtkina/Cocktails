//
//  UIFont +.swift
//  Cocktails
//
//  Created by Варвара Уткина on 04.08.2025.
//

import UIKit

enum ComicReliefStyle: String {
    case regular = "ComicRelief-Regular"
    case bold = "ComicRelief-Bold"
}

extension UIFont {
    static func playWrite(size: CGFloat) -> UIFont {
        let nameFont = "PlaywriteAUNSW-Regular"
        
        guard let font = UIFont(name: nameFont, size: size) else {
            assertionFailure("Шрифт \(nameFont) не найден. Добавьте его в проект и Info.plist")
            return UIFont.systemFont(ofSize: size, weight: .regular)
        }
        return font
    }
    
    static func comic(style: ComicReliefStyle, size: CGFloat) -> UIFont {
        guard let font = UIFont(name: style.rawValue, size: size) else {
            assertionFailure("Шрифт \(style.rawValue) не найден. Добавьте его в проект и Info.plist")
            return UIFont.systemFont(
                ofSize: size,
                weight: style == .regular ? .regular : .bold
            )
        }
        return font
    }
}
