//
//  Card.swift
//  Flashzilla
//
//  Created by Kelsey Steven on 12/10/26.
//

import Foundation


struct  Card: Codable, Identifiable, Equatable {
    var id = UUID()
    var prompt: String
    var answer: String
    
//    static let example = Card(prompt: "Who played the 13th Doctor in Doctor Who?",
//                              answer: "Jodie Whittaker")
}
