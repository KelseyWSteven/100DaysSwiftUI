//
//  ExampleData.swift
//  WhoIMet
//
//  Created by Kelsey Steven on 11/30/26.
//

import Foundation
import SwiftData
import SwiftUI


struct ExampleData: PreviewModifier {
    static func makeSharedContext() throws -> ModelContainer {
        let container = try ModelContainer(for: Contact.self)
        
        // Remove existing models so we don't add duplicates
        try? container.mainContext.delete(model: Contact.self)
        
        // Add a single Contact to to database
        let systemImg = UIImage(systemName: "photo.artframe")!
                .withTintColor(.cyan, renderingMode: .alwaysOriginal)
        let photoData = systemImg.pngData()!
        let person = Contact(name: "Janice Bean",
                            notes: "Met at mobile meetup in June",
                            photo: photoData)
        
        container.mainContext.insert(person)
        return container
    }
    
    func body(content: Content, context: ModelContainer) -> some View {
        content.modelContainer(context)
    }
}


// Testing implementation of ContactRepositoryProtocol
final class FakeContactRepository: ContactRepositoryProtocol {
    var contacts: [Contact] = []

    func fetchAll() throws -> [Contact] { contacts }
    
    func add(_ task: Contact) throws { contacts.append(task) }
    
    func delete(_ task: Contact) throws { contacts.removeAll { $0.id == task.id } }
    
    func updateContact(_ contact: Contact,
                       name: String?,
                       notes: String?,
                       photo: Data?) throws {
        guard let index = contacts.firstIndex(where: { $0.id == contact.id }) else { return }
        
        if let name = name {
            contacts[index].name = name
        }

        if let notes = notes {
            contacts[index].notes = notes
        }
        
        if let photo = photo {
            contacts[index].photo = photo
        }
    }
}
