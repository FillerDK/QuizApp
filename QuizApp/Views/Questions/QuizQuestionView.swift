//
//  QuizQuestionView.swift
//  QuizApp
//
//  Created by dmu mac 35 on 14/12/2025.
//

import SwiftUI

struct QuizQuestionView: View {
    @Environment(StateController.self) private var stateController

    @State private var result: AnswerResult?
    @State private var hasAnswered = false

    private let buttonColors: [Color] = [.green, .red, .yellow, .blue]

    private func answer(_ answer: String) {
        guard
            !hasAnswered,
            let question = stateController.currentQuestion
        else { return }
        
        let isCorrect = (question.correctAnswer == answer)
        
        hasAnswered = true
        stateController.registerAnswer(isCorrect: isCorrect)
        result = AnswerResult(isCorrect: isCorrect)
    }

    var body: some View {
        VStack {
            Text("Question: ")
                .font(.largeTitle).bold()
                .padding(5)
            
            if let question = stateController.currentQuestion {
                Text(question.question)
                    .font(.title)
                
                if question.type == "boolean" {
                    HStack {
                        Button("True") { answer("True") }
                            .tint(.green)
                        
                        Button("False") { answer("False") }
                            .tint(.red)
                    }
                    .font(.title.bold())
                    .clipShape(Capsule())
                    .buttonStyle(.borderedProminent)
                    .padding()
                } else {
                    VStack(spacing: 10) {
                        ForEach(
                            Array(
                                zip(
                                    stateController.currentOptions.indices,
                                    stateController.currentOptions
                                )
                            ),
                            id: \.0
                        ) { (index, option) in
                            MultipleChoiceButtonView(
                                answer: option,
                                color: buttonColors[index]
                            ) {
                                answer($0)
                            }
                            .disabled(hasAnswered)
                        }
                    }
                    .padding()
                }
            } else {
                ProgressView("Loading Question...")
            }
        }
        .sheet(item: $result) { result in
            VStack {
                Text(result.isCorrect ? "Correct!" : "Incorrect!")
                    .font(.system(size: 60).bold())
                Button() {
                    self.result = nil
                    hasAnswered = false
                    if stateController.isFinished {
                        stateController.finishGame()
                    } else {
                        stateController.loadNextQuestion()
                    }
                } label: {
                    Label(
                        stateController.isFinished ? "Finish Game" : "Next Question",
                        systemImage: "chevron.right"
                    )
                }
                .font(.title.bold())
                .buttonStyle(.borderedProminent)
            }
            .interactiveDismissDisabled()
        }
    }
}

#Preview {
    @Previewable @State var stateController = StateController()

    QuizQuestionView()
        .environment(stateController)
}
