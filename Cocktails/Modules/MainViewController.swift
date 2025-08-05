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
        static var searchBarHeight: CGFloat { 56 }
    }
    
    // MARK: - UI Elements
    private let searchBar = UISearchBar()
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
    private var filteredCocktails: [Cocktail] = []
    
    private var isSearchBarEmpty: Bool {
        return searchBar.text?.isEmpty ?? true
    }
    
    private var isFiltering: Bool {
        return !isSearchBarEmpty
    }

    // MARK: - View Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        
        setupUI()
        setupSearchBar()
        
        let tapGesture = UITapGestureRecognizer(target: self, action: #selector(handleTap))
        tapGesture.cancelsTouchesInView = false
        view.addGestureRecognizer(tapGesture)
        
//        NetworkManager.shared.fetchCocktails { string in
//            print("Tread: \(Thread.current). Data: \(string)")
//        }
    }


    // MARK: -  Setup UI
    private func setupUI() {
        view.backgroundColor = .white
        
        view.addSubviews(titleLabel, searchBar, cocktailsTable)
        titleLabel.textAlignment = .center
        
        cocktailsTable.dataSource = self
        
        titleLabel.snp.makeConstraints { make in
            make.top.equalTo(view.safeAreaLayoutGuide.snp.top).inset(Drawing.topTitleInset)
            make.horizontalEdges.equalToSuperview().inset(Drawing.horizontalInset)
        }
        searchBar.snp.makeConstraints { make in
            make.top.equalTo(titleLabel.snp.bottom).offset(Drawing.topTitleInset)
            make.horizontalEdges.equalToSuperview().inset(Drawing.horizontalInset)
            make.height.equalTo(Drawing.searchBarHeight)
        }
        cocktailsTable.snp.makeConstraints { make in
            make.top.equalTo(searchBar.snp.bottom).offset(Drawing.topTitleInset)
            make.horizontalEdges.equalToSuperview().inset(Drawing.horizontalInset)
            make.bottom.equalTo(view.safeAreaLayoutGuide.snp.bottom)
        }
    }
    
    private func setupSearchBar() {
        searchBar.delegate = self
        searchBar.placeholder = "Search cocktail"
        searchBar.searchBarStyle = .minimal
        searchBar.autocapitalizationType = .none
    }
    
    private func filterContentForSearchText(_ searchText: String) {
        filteredCocktails = cocktails.filter { cocktail in
            return cocktail.name.lowercased().contains(searchText.lowercased())
        }
        cocktailsTable.reloadData()
    }
    
    // MARK: - Actions
    @objc private func handleTap(_ gesture: UITapGestureRecognizer) {
        if searchBar.isFirstResponder {
            searchBar.resignFirstResponder()
        }
    }
}

// MARK: - UITableViewDataSource
extension MainViewController: UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        isFiltering ? filteredCocktails.count : cocktails.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let cell = tableView.dequeueReusableCell(
            withIdentifier: CocktailTableViewCell.identifier,
            for: indexPath
        ) as? CocktailTableViewCell else { return UITableViewCell() }
        guard cocktails.indices.contains(indexPath.row) else { return UITableViewCell() }
        
        let cocktail = isFiltering
        ? filteredCocktails[indexPath.row]
        : cocktails[indexPath.row]
        
        cell.configure(with: cocktail)
       return cell
    }
}

// MARK: - UISearchBarDelegate
extension MainViewController: UISearchBarDelegate {
    func searchBar(_ searchBar: UISearchBar, textDidChange searchText: String) {
        filterContentForSearchText(searchText)
    }
    
    func searchBarSearchButtonClicked(_ searchBar: UISearchBar) {
        searchBar.resignFirstResponder()
    }
}
