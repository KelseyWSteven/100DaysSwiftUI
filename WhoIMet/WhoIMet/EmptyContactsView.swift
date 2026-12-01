//
//  EmptyContactsView.swift
//  WhoIMet
//
//  Created by Kelsey Steven on 11/30/26.
//

import SwiftUI

struct EmptyContactsView: View {
    var body: some View {
        VStack {
            Spacer()
            
            Text("No Contacts yet")
                .font(.headline)
                .padding()
            NavigationLink(value: Route.createItem) {
                VStack(spacing: 10) {
                    Image(systemName: "plus")
                        .foregroundStyle(.green)
                    Text("✨ Add new contact✨")
                        .foregroundStyle(.green)
                }
            }
            
            Spacer()
            Spacer()
        }
    }
}

#Preview {
    EmptyContactsView()
}
