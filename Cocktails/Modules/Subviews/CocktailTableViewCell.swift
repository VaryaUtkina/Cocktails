//
//  CocktailTableViewCell.swift
//  Cocktails
//
//  Created by Варвара Уткина on 05.08.2025.
//

import UIKit
import SnapKit

final class CocktailTableViewCell: UITableViewCell {
    static let identifier = "CocktailCell"
    
    private enum Drawing {
        static var horizontalInset: CGFloat { 16 }
        static var verticalInset: CGFloat { 8 }
    }
    
    // MARK: - UI Elements
    private let colorView: UIView = {
        let colorView = UIView()
        colorView.backgroundColor = .yellow.withAlphaComponent(0.5)
        colorView.layer.cornerRadius = 20
        colorView.clipsToBounds = true
        return colorView
    }()
    private let subStack: UIStackView = {
        let stack = UIStackView()
        stack.axis = .vertical
        stack.spacing = Drawing.verticalInset
        stack.alignment = .fill
        return stack
    }()
    private let nameLabel = UILabel.create(color: .black, font: UIFont.playWrite(size: 22))
    private let ingredientsLabel: UILabel = {
        let label = UILabel.create(
            color: .darkGray,
            font: UIFont.comic(style: .bold, size: 12)
        )
        label.numberOfLines = 0
        label.textAlignment = .left
        return label
    }()
    private let recipeLabel = UILabel.create(color: .lightGray, font: UIFont.comic(style: .regular, size: 10))
    
    // MARK: - Initializers
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super.init(style: style, reuseIdentifier: reuseIdentifier)
        setupUI()
    }
    
    @available(*, unavailable)
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    // MARK: - Public Methods
    func configure(with cocktail: Cocktail) {
        nameLabel.text = cocktail.name
        ingredientsLabel.text = cocktail.ingredients.joined(separator: "\n")
        recipeLabel.text = cocktail.instructions
    }
    
    // MARK: - Setup UI
    private func setupUI() {
        selectionStyle = .none
        backgroundColor = .clear
        
        addSubview(colorView)
        colorView.addSubviews(nameLabel, subStack)
        subStack.addArrangedSubviews(ingredientsLabel, recipeLabel)
        
        recipeLabel.numberOfLines = 0
        nameLabel.numberOfLines = 0
        
        colorView.snp.makeConstraints { make in
            make.horizontalEdges.top.equalToSuperview()
            make.bottom.equalToSuperview().inset(Drawing.verticalInset)
        }
        nameLabel.snp.makeConstraints { make in
            make.top.equalToSuperview().inset(Drawing.verticalInset)
            make.horizontalEdges.equalToSuperview().inset(Drawing.horizontalInset)
        }
        subStack.snp.makeConstraints { make in
            make.top.equalTo(nameLabel.snp.bottom).offset(Drawing.verticalInset)
            make.bottom.equalTo(colorView.snp.bottom).inset(Drawing.verticalInset)
            make.horizontalEdges.equalToSuperview().inset(Drawing.horizontalInset)
        }
    }
}
