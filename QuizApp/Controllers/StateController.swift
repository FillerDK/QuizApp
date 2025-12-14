//
//  StateController.swift
//  QuizApp
//
//  Created by dmu mac 35 on 14/12/2025.
//

import Foundation

@Observable
class StateController {
    
    var questions: [Question] = []
    var currentQuestion: Question?
    var currentOptions: [String] = []
    
    var score: Int = 0
    var currentQuestionIndex: Int = 0
    
    var isFinished = false
    var isGameOver = false
    
    func startQuiz(withCategory category: Category, andDifficulty difficulty: Difficulty) async {
        do {
            questions = try await NetworkServices.getQuestions(
                withCategory: category,
                andDifficulty: difficulty
            )
            loadNextQuestion()
        } catch {
            print("Error fetching questions: \(error)")
        }
    }
    
    func loadNextQuestion() {
        let question = questions[currentQuestionIndex]
        currentQuestion = question
        
        if question.type == "multiple" {
            currentOptions = (question.incorrectAnswers + [question.correctAnswer])
            currentOptions.shuffle()
        } else {
            currentOptions = []
        }
        
        currentQuestionIndex += 1
        
        if currentQuestionIndex >= questions.count {
            isFinished = true
        }
    }
    
    func registerAnswer(isCorrect: Bool) {
        if isCorrect {
            score += 1
        }
    }
    
    func finishGame() {
        isGameOver = true
    }
    
    func reset() {
        questions = []
        currentQuestion = nil
        currentOptions = []
        
        currentQuestionIndex = 0
        score = 0
        
        isFinished = false
        isGameOver = false
    }
}
