//
//  Question.swift
//  QuizApp
//
//  Created by dmu mac 35 on 14/12/2025.
//

import Foundation

struct Question: Codable {
    let type: String
    let difficulty: String
    let category: String
    let question: String
    let correctAnswer: String
    let incorrectAnswers: [String]
}
