//
//  FinishedView.swift
//  QuizApp
//
//  Created by dmu mac 35 on 14/12/2025.
//

import SwiftUI

struct FinishedView: View {
    @Environment(StateController.self) private var stateController

    let onExit: () -> Void

    var body: some View {
        VStack(spacing: 30) {
            Text("Final Score")
                .font(.largeTitle.bold())

            Text("\(stateController.score) / 10")
                .font(.system(size: 50).bold())

            Button("Go to main menu") {
                onExit()
            }
            .font(.largeTitle.bold())
            .buttonStyle(.borderedProminent)
        }
        .padding()
    }
}

#Preview {
    @Previewable @State var stateController = StateController()

    FinishedView() { }
        .environment(stateController)
}
