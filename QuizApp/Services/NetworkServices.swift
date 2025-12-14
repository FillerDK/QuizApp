//
//  NetworkServices.swift
//  QuizApp
//
//  Created by dmu mac 35 on 14/12/2025.
//

import Foundation

class NetworkServices {
    static func getQuestions(withCategory category: Category, andDifficulty difficulty: Difficulty) async throws -> [Question] {
        let endpoint = "https://opentdb.com/api.php?amount=10&category=\(category.rawValue)&difficulty=\(difficulty.rawValue)&type=multiple"
        
        guard let url = URL(string: endpoint) else {
            throw NetworkError.invalidURL
        }
        
        let (data, response) = try await URLSession.shared.data(from: url)
        
        guard let http = response as? HTTPURLResponse, http.statusCode == 200 else {
            throw NetworkError.noDataReceived
        }
        
        do {
            let decoder = JSONDecoder()
            decoder.keyDecodingStrategy = .convertFromSnakeCase
            return try decoder.decode(TriviaResponse.self, from: data).results
        } catch {
            print(error.localizedDescription)
            throw NetworkError.decodingError
        }
    }
}
