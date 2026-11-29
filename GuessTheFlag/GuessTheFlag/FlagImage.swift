//
//  FlagImage.swift
//  GuessTheFlag
//
//  Created by Kelsey Steven on 11/29/26.
//

import SwiftUI


struct FlagImage: View {
    let imageName: String
    let accessibilityLabel: String
    
    var body: some View {
        Image(imageName)
            .clipShape(.rect(cornerRadius: 20))
            .shadow(radius: 5)
            .accessibilityLabel(accessibilityLabel)
    }
}


#Preview {
    let name = ContentView.ViewModel.countryData.keys.first!
    let label = ContentView.ViewModel.countryData.values.first!
    FlagImage(imageName: name, accessibilityLabel: label)
}
