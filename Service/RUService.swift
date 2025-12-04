//
//  RUService.swift
//  SP_SwiftUI_Concurrency
//
//  Created by Willy Hsu on 2025/12/3.
//

import Foundation

protocol RandomUserService {
    func fetchRandomUser() async throws -> RUResponse
}

struct RUService: RandomUserService {
    private enum Constants {
        static let baseURL = "https://randomuser.me/api/"
        static let successStatusCodeRange = 200..<300
    }
    
    func fetchRandomUser() async throws -> RUResponse {
        guard let url = URL(string: Constants.baseURL) else {
            throw URLError(.badURL)
        }
        
        let (data, response) = try await URLSession.shared.data(from: url)
        
        guard let httpResponse = response as? HTTPURLResponse,
              Constants.successStatusCodeRange.contains(httpResponse.statusCode) else {
            throw URLError(.badServerResponse)
        }
        
        return try JSONDecoder().decode(RUResponse.self, from: data)
    }
}
