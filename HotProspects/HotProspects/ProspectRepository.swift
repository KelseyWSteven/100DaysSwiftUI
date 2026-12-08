//
//  ProspectRepository.swift
//  HotProspects
//
//  Created by Kelsey Steven on 12/7/26.
//

import Foundation
import SwiftData


protocol ProspectRepositoryProtocol {
    func fetchAll() throws -> [Prospect]
    func add(_ prospect: Prospect) throws
    func delete(_ prospect: Prospect) throws
    func update(_ prospect: Prospect,
                name: String?,
                email: String?) throws
}


final class ProspectRepository: ProspectRepositoryProtocol {
    private let context: ModelContext
    
    
    init(context: ModelContext) {
        self.context = context
    }
    
    func fetchAll() throws -> [Prospect] {
        let sortDescriptor = SortDescriptor(\Prospect.name, order: .forward)
        let fetchDescriptor = FetchDescriptor<Prospect>(sortBy: [sortDescriptor])
        return try context.fetch(fetchDescriptor)
    }
    
    func add(_ prospect: Prospect) throws {
        context.insert(prospect)
        try context.save()
    }
    
    func delete(_ prospect: Prospect) throws {
        context.delete(prospect)
        try context.save()
    }
    
    func update(_ prospect: Prospect, name: String?, email: String?) throws {
        if let name = name {
            prospect.name = name
        }
        
        if let email = email {
            prospect.emailAddress = email
        }
        
        try context.save()
    }
}
