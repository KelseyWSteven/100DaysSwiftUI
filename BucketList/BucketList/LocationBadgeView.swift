//
//  LocationBadgeView.swift
//  BucketList
//
//  Created by Kelsey Steven on 11/25/26.
//

import SwiftUI

struct LocationBadgeView: View {
    var body: some View {
        Image(systemName: "star.circle")
            .resizable()
            .foregroundStyle(.red)
            .frame(width: 44, height: 44)
            .background(.white)
            .clipShape(.circle)
    }
}

#Preview {
    LocationBadgeView()
}
