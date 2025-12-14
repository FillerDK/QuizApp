//
//  Difficulty.swift
//  QuizApp
//
//  Created by dmu mac 35 on 14/12/2025.
//

enum Difficulty: String, CaseIterable, Identifiable {
    case easy, medium, hard
    
    var id: Self { self }
}
