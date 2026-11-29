//
//  ContentView.swift
//  GuessTheFlag
//
//  Created by Kelsey Steven on 11/13/26.
//

import SwiftUI


struct ContentView: View {
    @State private var viewModel = ViewModel()
    
    
    var body: some View {
        ZStack {
            BackgroundView()
            
            GameView(viewModel: viewModel)
        }
        .alert(viewModel.scoreTitle, isPresented: $viewModel.showingScore) {
            Button("Continue", action: viewModel.askQuestion)
        } message: {
            VStack{
                if viewModel.showCorrection {
                    Text(viewModel.correction)
                }
                Text(viewModel.currentScoreText)
            }
        }
        .alert("Game Ended", isPresented: $viewModel.showingGameOver) {
            Button("Start new game", action: viewModel.startNewGame)
        } message: {
            Text(viewModel.finalScoreText)
        }
    }
}

#Preview {
    ContentView()
}
