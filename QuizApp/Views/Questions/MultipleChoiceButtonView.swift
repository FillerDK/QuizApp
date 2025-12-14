//
//  MultipleChoiceButtonView.swift
//  QuizApp
//
//  Created by dmu mac 35 on 14/12/2025.
//

import SwiftUI

struct MultipleChoiceButtonView: View {

    let answer: String
    let color: Color

    let onCommit: (_ answer: String) -> Void

    private func answerFunc(_ answer: String) {
        onCommit(answer)
    }

    var body: some View {
        Button(answer) {
            answerFunc(answer)
        }
        .font(.title.bold())
        .tint(color)
        .buttonStyle(.borderedProminent)
    }
}

#Preview {
    MultipleChoiceButtonView(
        answer: "Option 1",
        color: .blue,
    ) { something in
        print("Pressed")
    }
}
