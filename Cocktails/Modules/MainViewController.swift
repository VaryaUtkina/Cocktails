//
//  ViewController.swift
//  Cocktails
//
//  Created by Варвара Уткина on 04.08.2025.
//

import UIKit
import SnapKit

final class MainViewController: UIViewController {
    
    private enum Drawing {
        static var horizontalInset: CGFloat { 16 }
        static var topTitleInset: CGFloat { 8 }
    }
    
    // MARK: - UI Elements
    private let searchController = UISearchController(searchResultsController: nil)
    private let titleLabel = UILabel.create(
        text: "Cocktails",
        color: .systemPink,
        font: UIFont.playWrite(size: 40)
    )
    private let cocktailsTable: UITableView = {
        let table = UITableView()
        table.separatorStyle = .none
        table.register(
            CocktailTableViewCell.self,
            forCellReuseIdentifier: CocktailTableViewCell.identifier
        )
        table.rowHeight = UITableView.automaticDimension
        table.estimatedRowHeight = 50
        return table
    }()
    
    // MARK: - Private Properties
    private let cocktails: [Cocktail] = Cocktail.getCocktails()

    // MARK: - View Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        
        setupUI()
//        NetworkManager.shared.fetchCocktails { string in
//            print("Tread: \(Thread.current). Data: \(string)")
//        }
    }


    // MARK: -  Setup UI
    private func setupUI() {
        view.backgroundColor = .white
        
        view.addSubviews(titleLabel, cocktailsTable)
        titleLabel.textAlignment = .center
        
        cocktailsTable.dataSource = self
        
        titleLabel.snp.makeConstraints { make in
            make.top.equalTo(view.safeAreaLayoutGuide.snp.top).inset(Drawing.topTitleInset)
            make.horizontalEdges.equalToSuperview().inset(Drawing.horizontalInset)
        }
        cocktailsTable.snp.makeConstraints { make in
            make.top.equalTo(titleLabel.snp.bottom).offset(-Drawing.topTitleInset)
            make.horizontalEdges.equalToSuperview().inset(Drawing.horizontalInset)
            make.bottom.equalTo(view.safeAreaLayoutGuide.snp.bottom)
        }
    }
}

// MARK: - UITableViewDataSource
extension MainViewController: UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        cocktails.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let cell = tableView.dequeueReusableCell(
            withIdentifier: CocktailTableViewCell.identifier,
            for: indexPath
        ) as? CocktailTableViewCell else { return UITableViewCell() }
        guard cocktails.indices.contains(indexPath.row) else { return UITableViewCell() }
        
        let cocktail = cocktails[indexPath.row]
        cell.configure(with: cocktail)
       return cell
    
    }
}
