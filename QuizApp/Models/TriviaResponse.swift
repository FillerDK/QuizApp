//
//  TriviaResponse.swift
//  QuizApp
//
//  Created by dmu mac 35 on 14/12/2025.
//

import Foundation

struct TriviaResponse: Codable {
    let responseCode: Int
    let results: [Question]
}
