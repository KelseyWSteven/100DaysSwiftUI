//
//  ContactRepository.swift
//  WhoIMet
//
//  Created by Kelsey Steven on 11/30/26.
//

import SwiftData
import Foundation


protocol ContactRepositoryProtocol {
    func fetchAll() throws -> [Contact]
    func add(_ contact: Contact) throws
    func delete(_ contact: Contact) throws
    func updateContact(_ contact: Contact,
                       name: String?,
                       notes: String?,
                       photo: Data?) throws
}


final class ContactRepository: ContactRepositoryProtocol {
    private let context: ModelContext
    
    
    init(context: ModelContext) {
        self.context = context
    }
    
    func fetchAll() throws -> [Contact] {
        let descriptor = FetchDescriptor<Contact>(
                sortBy: [SortDescriptor(\.name, order: .forward)])
        return try context.fetch(descriptor)
    }
    
    func add(_ contact: Contact) throws {
        context.insert(contact)
        try context.save()
    }
    
    func delete(_ contact: Contact) throws {
        context.delete(contact)
        try context.save()
    }
    
    func updateContact(_ contact: Contact,
                       name: String? = nil,
                       notes: String? = nil,
                       photo: Data? = nil) throws {
        if let name = name {
            contact.name = name
        }

        if let notes = notes {
            contact.notes = notes
        }
        
        if let photo = photo {
            contact.photo = photo
        }
        
        try context.save()
    }
}


