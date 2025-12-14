//
//  ContentView.swift
//  QuizApp
//
//  Created by dmu mac 35 on 14/12/2025.
//

import SwiftUI

struct ContentView: View {

    @State private var stateController = StateController()
    @State private var isOptionsSheetShowing: Bool = false
    @State private var isQuizActive: Bool = false

    var body: some View {
        NavigationStack {
            if stateController.isGameOver {
                FinishedView {
                    stateController.reset()
                    isQuizActive.toggle()
                }
                .environment(stateController)
            } else if isQuizActive {
                QuizQuestionView()
                    .environment(stateController)
                    .toolbar() {
                        ToolbarItem(placement: .topBarLeading) {
                            Text("\(stateController.score)")
                        }

                        ToolbarItem(placement: .topBarTrailing) {
                            Text("\(stateController.currentQuestionIndex) / 10")
                        }
                    }
            } else {
                VStack {
                    Text("Welcome to the Quiz Game")
                        .font(.system(size: 40).bold())
                        .sheet(isPresented: $isOptionsSheetShowing) {
                            QuizOptionsView { cat, diff in
                                Task {
                                    await stateController.startQuiz(
                                        withCategory: cat,
                                        andDifficulty: diff
                                    )
                                }
                                isQuizActive.toggle()
                            }
                        }

                    Button {
                        isOptionsSheetShowing.toggle()
                    } label: {
                        Text("Start QUIZ")
                            .font(.system(size: 30))
                    }
                    .buttonStyle(.borderedProminent)
                    .clipShape(.capsule(style: .circular))
                    .tint(.purple)
                }
                
            }
        }

    }
}

#Preview {
    ContentView()
}
