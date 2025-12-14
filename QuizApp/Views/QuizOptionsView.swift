//
//  QuizOptionsView.swift
//  QuizApp
//
//  Created by dmu mac 35 on 14/12/2025.
//

import SwiftUI

struct QuizOptionsView: View {
    @Environment(\.dismiss) private var dismiss
    
    @State private var selectedCategory: Category = .generalKnowledge
    @State private var selectedDifficulty: Difficulty = .easy
    
    let onCommit: (_ category: Category, _ difficulty: Difficulty) -> Void
    
    private func startQuiz() {
        onCommit(selectedCategory, selectedDifficulty)
        dismiss()
    }
    
    var body: some View {
        NavigationStack {
            Form() {
                Picker("Category", selection: $selectedCategory) {
                    ForEach(Category.allCases) { category in
                        Text(category.displayName).tag(category)
                    }
                }
                Picker("Difficulty", selection: $selectedDifficulty) {
                    ForEach(Difficulty.allCases) { difficulty in
                        Text(difficulty.rawValue.capitalized).tag(difficulty)
                    }
                }
                Button {
                    startQuiz()
                } label: {
                    Text("Start Quiz")
                }
            }
            .navigationTitle("QUIZ Options")
        }
    }
}

#Preview {
    QuizOptionsView() { cat, diff in
        print("Category: \(cat), Difficulty: \(diff)")
    }
}
