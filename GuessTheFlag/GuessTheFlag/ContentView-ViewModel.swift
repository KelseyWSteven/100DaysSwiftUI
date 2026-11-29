//
//  ContentView-ViewModel.swift
//  GuessTheFlag
//
//  Created by Kelsey Steven on 11/29/26.
//

import Foundation


extension ContentView {
    @Observable
    class ViewModel {
        static let countryData = [
            "Estonia": "Flag with three horizontal stripes. Top stripe blue, middle stripe black, bottom stripe white.",
            "France": "Flag with three vertical stripes. Left stripe blue, middle stripe white, right stripe red.",
            "Germany": "Flag with three horizontal stripes. Top stripe black, middle stripe red, bottom stripe gold.",
            "Ireland": "Flag with three vertical stripes. Left stripe green, middle stripe white, right stripe orange.",
            "Italy": "Flag with three vertical stripes. Left stripe green, middle stripe white, right stripe red.",
            "Nigeria": "Flag with three vertical stripes. Left stripe green, middle stripe white, right stripe green.",
            "Poland": "Flag with two horizontal stripes. Top stripe white, bottom stripe red.",
            "Spain": "Flag with three horizontal stripes. Top thin stripe red, middle thick stripe gold with a crest on the left, bottom thin stripe red.",
            "UK": "Flag with overlapping red and white crosses, both straight and diagonally, on a blue background.",
            "Ukraine": "Flag with two horizontal stripes. Top stripe blue, bottom stripe yellow.",
            "US": "Flag with many red and white stripes, with white stars on a blue background in the top-left corner."
        ]
        
        
        var countries = countryData.keys.shuffled()
        var answer = Int.random(in: 0...2)
        var userChoice = -1
        var showingScore = false
        var showingGameOver = false
        var scoreTitle = ""
        var score = 0
        var questionsAsked = 1
        
        let totalQuestions = 8
        
        var correction: String {
            let country = countries[userChoice]
            return "You chose the flag of \(country)"
        }
        
        var currentScoreText: String {
            "Your score is \(score)"
        }
        
        var finalScoreText: String {
            "Your score was \(score)/\(totalQuestions)"
        }
        
        var showCorrection: Bool {
            scoreTitle == "Wrong"
        }
        
        
        func askQuestion() {
            countries.shuffle()
            answer = Int.random(in: 0...2)
            questionsAsked += 1
        }
        
        func startNewGame() {
            userChoice = -1
            score = 0
            scoreTitle = ""
            showingScore = false
            questionsAsked = 1
            askQuestion()

            showingGameOver = false
        }
        
        func flagTapped(_ number: Int) {
            userChoice = number

            let isCorrect = number == answer
            scoreTitle = isCorrect ? "Correct" : "Wrong"
            score += isCorrect ? 1 : 0

            if questionsAsked < totalQuestions {
                showingScore = true
            } else {
                showingGameOver = true
            }
        }
        
        func getCountryLabel(_ selection: Int) -> String {
            ViewModel.countryData[countries[selection], default: "Unknown Flag"]
        }
    }
}
