//
//  ExampleData.swift
//  WhoIMet
//
//  Created by Kelsey Steven on 11/30/26.
//

import Foundation
import SwiftData
import SwiftUI


extension Contact {
    static var exampleData: Contact {
        let seattleLocation = CLLocation(latitude: 47.6062, longitude: -122.3321)
        let locationData = try! NSKeyedArchiver.archivedData(
                withRootObject: seattleLocation,
                requiringSecureCoding: true
        )
        
        let systemImg = UIImage(systemName: "photo.artframe")!
                .withTintColor(.cyan, renderingMode: .alwaysOriginal)
        let photoData = systemImg.pngData()!
        
        return Contact(name: "Janice Bean",
                             notes: "Met at mobile meetup in June",
                             location: locationData,
                             photo: photoData)
    }
}


struct ExampleData: PreviewModifier {
    static func makeSharedContext() throws -> ModelContainer {
        let container = try ModelContainer(for: Contact.self)
        
        // Remove existing models so we don't add duplicates
        try? container.mainContext.delete(model: Contact.self)
        
        // Add a single Contact to to database
        container.mainContext.insert(Contact.exampleData)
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
