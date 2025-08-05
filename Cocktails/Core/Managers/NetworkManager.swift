//
//  NetworkManager.swift
//  Quatoday
//
//  Created by Варвара Уткина on 29.07.2025.
//

import Foundation

enum NetworkError: Error {
    case invalidURL
}

final class NetworkManager {
    static let shared = NetworkManager()
    
    private init() {}
    
    func fetchCocktails(completion: @escaping ((String) -> Void)) {
        guard let url = URL(string: "https://api.api-ninjas.com/v1/cocktail") else {
            completion("invalidURL")
            return
        }
        var request = URLRequest(url: url)
        request.timeoutInterval = 60.0
        request.setValue("AoiuIc9PN/06y8rp60gLEA==EudrOwXJLfIHvUTy", forHTTPHeaderField: "X-Api-Key")
        
        URLSession.shared.dataTask(with: request) {(data, response, error) in
            if let error {
                completion("error: \(error)")
                return
            }
            
            guard let data else {
                completion("no data")
                return
            }
            guard let dataString = String(data: data, encoding: .utf8) else {
                completion("no dataString")
                return
            }
            completion("dataString: \(dataString)")
        }.resume()
    }
}
