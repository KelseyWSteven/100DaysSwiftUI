//
//  ContentView-ViewModel.swift
//  WhoIMet
//
//  Created by Kelsey Steven on 11/30/26.
//

import Foundation


extension ContentView {
    enum LoadingState {
        case loading, success, failed
    }
    
    
    @Observable
    class ViewModel {
        private let repository: ContactRepositoryProtocol
        
        var contacts: [Contact] = []
        var loadingState: LoadingState = .loading
        var errorMessage: String?
        
        var hasContacts: Bool {
            contacts.count > 0
        }
        
        init(repository: ContactRepositoryProtocol) {
            self.repository = repository
        }
        
        func loadContacts() {
            do {
                contacts = try repository.fetchAll()
                loadingState = .success
                errorMessage = nil
            } catch {
                loadingState = .failed
                errorMessage = "Failed to load contacts"
            }
        }
        
        func add(contact: Contact) {
            do {
                try repository.add(contact)
                loadContacts()
            } catch {
                errorMessage = "Failed to add contact"
            }
        }
        
        func delete(at offsets: IndexSet) {
            for offset in offsets {
                let contact = contacts[offset]
                do {
                    try repository.delete(contact)
                    loadContacts()
                } catch {
                    errorMessage = "Failed to delete contact"
                }
            }
        }
        
        func update(_ contact: Contact) {
            if let index = contacts.firstIndex(of: contact) {
                do {
                    try repository.updateContact(contacts[index],
                                                 name: contact.name,
                                                 notes: contact.notes,
                                                 photo: contact.photo)
                    loadContacts()
                } catch {
                    errorMessage = "Failed to update contact"
                }
            }
        }
    }
}
