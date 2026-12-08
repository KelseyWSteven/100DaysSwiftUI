//
//  ProspectRowView.swift
//  HotProspects
//
//  Created by Kelsey Steven on 12/7/26.
//

import SwiftUI
import SwiftData


struct ProspectRowView: View {
    let prospect: Prospect
    let showIcon: Bool
    let uncontactedIcon: String
    let contactedIcon: String
    
    
    var body: some View {
        NavigationLink(value: Route.detailView(prospect)) {
            HStack {
                VStack(alignment: .leading) {
                    Text(prospect.name)
                        .font(.headline)
                    Text(prospect.emailAddress)
                        .foregroundStyle(.secondary)
                }
                
                if showIcon {
                    Spacer()
                    
                    let imageName = prospect.isContacted ? contactedIcon : uncontactedIcon
                    Image(systemName: imageName)
                }
            }
        }
    }
}

#Preview(traits: .modifier(ExampleData())) {
    @Previewable @Query var prospects: [Prospect]
    let contactedIcon = "person.crop.circle.fill.badge.checkmark"
    let uncontactedIcon = "person.crop.circle.badge.xmark"
    
    ProspectRowView(prospect: prospects.first!,
                    showIcon: true,
                    uncontactedIcon: uncontactedIcon,
                    contactedIcon: contactedIcon)
}
