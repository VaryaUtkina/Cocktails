//
//  NetworkManager.swift
//  Quatoday
//
//  Created by Варвара Уткина on 29.07.2025.
//

import Foundation

enum NetworkError: Error {
    case invalidURL
    case noData
    case unknown(error: Error)
}

final class NetworkManager {
    static let shared = NetworkManager()
    
    // MARK: - Initializers
    private init() {}
    
    // MARK: - Public Methods
    func fetchCocktails(completion: @escaping ((Result<String, NetworkError>) -> Void)) {
        guard let url = URL(string: "https://api.api-ninjas.com/v1/cocktail") else {
            completion(.failure(.invalidURL))
            return
        }
        var request = URLRequest(url: url)
        request.timeoutInterval = 60.0
        request.setValue("AoiuIc9PN/06y8rp60gLEA==EudrOwXJLfIHvUTy", forHTTPHeaderField: "X-Api-Key")
        
        URLSession.shared.dataTask(with: request) { (data, response, error) in
            if let error {
                completion(.failure(.unknown(error: error)))
                return
            }
            
            guard let data else {
                completion(.failure(.noData))
                return
            }
            guard let dataString = String(data: data, encoding: .utf8) else {
                completion(.failure(.noData))
                return
            }
            completion(.success("dataString: \(dataString)"))
        }.resume()
    }
}
