//
//  ExampleData.swift
//  HotProspects
//
//  Created by Kelsey Steven on 12/7/26.
//

import SwiftData
import SwiftUI


extension Prospect {
    static var exampleData: [Prospect] {
        let prospectOne = Prospect(name: "Paul Hudson",
                                   emailAddress: "paul@hackingwithswift.com",
                                   isContacted: false)
        let prospectTwo = Prospect(name: "Paula Huudsohn",
                                   emailAddress: "paula@huudsohn.com",
                                   isContacted: true)
        let prospectThree = Prospect(name: "Cloaked Stranger",
                                   emailAddress: "mystery@unknown.com",
                                   isContacted: false)
        
        return [prospectOne, prospectTwo, prospectThree]
    }
}


struct ExampleData: PreviewModifier {
    static func makeSharedContext() throws -> ModelContainer {
        let container = try ModelContainer(for: Prospect.self)
        
        // Remove existing models so we don't add duplicates
        try? container.mainContext.delete(model: Prospect.self)
        
        // Add Prospects to database
        for prospect in Prospect.exampleData {
            container.mainContext.insert(prospect)
        }
        return container
    }
    
    func body(content: Content, context: ModelContainer) -> some View {
        content.modelContainer(context)
    }
}
