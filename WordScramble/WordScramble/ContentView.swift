//
//  ContentView.swift
//  WordScramble
//
//  Created by Kelsey Steven on 11/14/26.
//

import SwiftUI

struct ContentView: View {
    @State private var viewModel = ContentView.ViewModel()
    
    
    var body: some View {
        NavigationStack {
            List {
                Section {
                    TextField("Enter your word",
                              text: $viewModel.newWord)
                        .textInputAutocapitalization(.never)
                        .onSubmit {
                            withAnimation {
                                viewModel.addNewWord()
                            }
                        }
                }
                
                Section {
                    ForEach(viewModel.usedWords, id: \.self) { word in
                        HStack {
                            Image(systemName: "\(word.count).circle")
                            Text(word)
                        }
                        .accessibilityElement()
                        .accessibilityLabel("\(word), \(word.count) letters")
                    }
                }
            }
            .navigationTitle(viewModel.rootWord)
            .onAppear(perform: viewModel.startGame)
            .alert(viewModel.errorTitle, isPresented: $viewModel.showingError) { } message: {
                Text(viewModel.errorMessage)
            }
        }
    }
    

}

#Preview {
    ContentView()
}
