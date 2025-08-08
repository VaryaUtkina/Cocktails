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
    private let activityIndicator = UIActivityIndicatorView(style: .large)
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
    
    // MARK: - Dependencies
    private let networkManager: NetworkManager
    
    // MARK: - Private Properties
    private var cocktails: [Cocktail] = []
    private var filteredCocktails: [Cocktail] = []
    
    private var isSearchBarEmpty: Bool {
        return searchBar.text?.isEmpty ?? true
    }
    
    private var isFiltering: Bool {
        return !isSearchBarEmpty
    }
    
    // MARK: - Initializers
    init(networkManager: NetworkManager) {
        self.networkManager = networkManager
        super.init(nibName: nil, bundle: nil)
    }
    
    @available(*, unavailable)
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    // MARK: - View Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        
        setupUI()
        setupSearchBar()
        showLoading()
        fetchCocktails()
    }


    // MARK: -  Setup UI
    private func setupUI() {
        view.backgroundColor = .white
        
        view.addSubviews(titleLabel, searchBar, cocktailsTable, activityIndicator)
        titleLabel.textAlignment = .center
        
        cocktailsTable.dataSource = self
        
        let tapGesture = UITapGestureRecognizer(target: self, action: #selector(handleTap))
        tapGesture.cancelsTouchesInView = false
        view.addGestureRecognizer(tapGesture)
        
        titleLabel.snp.makeConstraints { make in
            make.top.equalTo(view.safeAreaLayoutGuide.snp.top).inset(Drawing.topTitleInset)
            make.horizontalEdges.equalToSuperview().inset(Drawing.horizontalInset)
        }
        searchBar.snp.makeConstraints { make in
            make.top.equalTo(titleLabel.snp.bottom)
            make.horizontalEdges.equalToSuperview().inset(Drawing.topTitleInset)
            make.height.equalTo(Drawing.searchBarHeight)
        }
        cocktailsTable.snp.makeConstraints { make in
            make.top.equalTo(searchBar.snp.bottom)
            make.horizontalEdges.equalToSuperview().inset(Drawing.horizontalInset)
            make.bottom.equalTo(view.safeAreaLayoutGuide.snp.bottom)
        }
        activityIndicator.snp.makeConstraints { make in
            make.center.equalToSuperview()
        }
    }
    
    private func setupSearchBar() {
        searchBar.delegate = self
        searchBar.placeholder = "Search cocktail"
        searchBar.searchBarStyle = .minimal
        searchBar.autocapitalizationType = .none
        searchBar.backgroundColor = .clear
        searchBar.backgroundImage = UIImage()
        
        
        if let textField = searchBar.value(forKey: "searchField") as? UITextField {
            textField.textColor = .darkGray
            textField.font = UIFont.playWrite(size: 16)
            
            textField.attributedPlaceholder = NSAttributedString(
                string: "Search cocktail ",
                attributes: [.foregroundColor: UIColor.lightGray]
            )
            
            if let glassIconView = textField.leftView as? UIImageView {
                glassIconView.tintColor = .systemPink
            }
            textField.backgroundColor = UIColor.yellow.withAlphaComponent(0.5)
            textField.layer.cornerRadius = 18
            textField.layer.masksToBounds = true
            
            if let clearButton = textField.value(forKey: "_clearButton") as? UIButton {
                let clearImage = UIImage(systemName: "xmark.circle.fill")?
                    .withRenderingMode(.alwaysTemplate)
                    .withTintColor(.systemPink)
                clearButton.setImage(clearImage, for: .normal)
            }
        }
        UITextField.appearance(whenContainedInInstancesOf: [UISearchBar.self]).tintColor = .systemPink
        
        UIBarButtonItem.appearance(whenContainedInInstancesOf: [UISearchBar.self]).setTitleTextAttributes(
            [.foregroundColor: UIColor.systemPink],
            for: .normal
        )
    }
    
    private func filterContentForSearchText(_ searchText: String) {
        filteredCocktails = cocktails.filter { cocktail in
            return cocktail.name.lowercased().contains(searchText.lowercased())
        }
        cocktailsTable.reloadData()
    }
    
    // MARK: - Network
    func fetchCocktails() {
        NetworkManager.shared.fetchCocktails { [weak self] result in
            self?.hideLoading()
            
            DispatchQueue.main.async {
                switch result {
                case .success(let givenCocktails):
                    self?.cocktails = givenCocktails
                    self?.cocktailsTable.reloadData()
                case .failure(let error):
                    print("‼️ERROR: \(error)")
                    self?.showFailAlert()
                }
            }
        }
    }
    
    private func showLoading() {
        DispatchQueue.main.async {
            self.activityIndicator.startAnimating()
            self.cocktailsTable.isHidden = true
        }
    }
    
    private func hideLoading() {
        DispatchQueue.main.async {
            self.activityIndicator.stopAnimating()
            self.cocktailsTable.isHidden = false
        }
    }
    
    private func showFailAlert() {
        let alert = UIAlertController(
            title: "Ooops",
            message: """
            Something went wrong with Internet or Server.
            But we can show you our saved recipes!
            """,
            preferredStyle: .alert
        )
        let seeRecipesAction = UIAlertAction(title: "See saved recipes", style: .destructive) { [weak self] _ in
            self?.cocktails = Cocktail.getCocktails()
            self?.cocktailsTable.reloadData()
        }
        alert.addAction(seeRecipesAction)
        present(alert, animated: true)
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
