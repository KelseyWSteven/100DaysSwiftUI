//
//  PlayAreaModifier.swift
//  GuessTheFlag
//
//  Created by Kelsey Steven on 11/29/26.
//

import SwiftUI


struct PlayArea: ViewModifier {
    func body(content: Content) -> some View {
        content
            .frame(maxWidth: .infinity)
            .padding(.vertical, 20)
            .background(.regularMaterial)
            .clipShape(.rect(cornerRadius: 20))
    }
}


extension View {
    func playAreaStyle() -> some View {
        modifier(PlayArea())
    }
}
