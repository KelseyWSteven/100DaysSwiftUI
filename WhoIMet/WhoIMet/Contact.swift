//
//  Contact.swift
//  WhoIMet
//
//  Created by Kelsey Steven on 11/30/26.
//

import Foundation
import SwiftData


@Model
class Contact: Comparable {
    var name: String
    var notes: String
    @Attribute(.externalStorage) var photo: Data
    
    
    init(name: String, notes: String, photo: Data) {
        self.name = name
        self.notes = notes
        self.photo = photo
    }
    
    static func < (lhs: borrowing Contact, rhs: borrowing Contact) -> Bool {
        lhs.name < rhs.name
    }
    
}
