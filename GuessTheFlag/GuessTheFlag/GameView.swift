//
//  GameView.swift
//  GuessTheFlag
//
//  Created by Kelsey Steven on 11/29/26.
//

import SwiftUI

struct GameView: View {
    @Bindable var viewModel: ContentView.ViewModel
    
    var body: some View {
        VStack {
            Text("Guess the flag")
                .font(.largeTitle.weight(.bold))
                .foregroundStyle(.white)
            
            Spacer()
            
            VStack(spacing: 15) {
                VStack {
                    Text("Tap the flag of")
                        .font(.headline.weight(.heavy))
                        .foregroundStyle(.secondary)
                    Text(viewModel.countries[viewModel.answer])
                        .font(.largeTitle.weight(.semibold))
                }
                
                VStack(spacing: 30) {
                    ForEach(0..<3) { number in
                        Button {
                            viewModel.flagTapped(number)
                        } label: {
                            FlagImage(imageName: viewModel.countries[number],
                                      accessibilityLabel: viewModel.getCountryLabel(number))
                        }
                    }
                }
                    .padding(.top, 15)
            }
                .playAreaStyle()
            
            Spacer()
            Spacer()
            
            Text("Score: \(viewModel.score)")
                .foregroundStyle(.white)
                .font(.title.bold())
            
            Spacer()
        }
        .padding()
    }
}

#Preview {
    GameView(viewModel: ContentView.ViewModel())
}
