//
//  EditProspectView-ViewModel.swift
//  HotProspects
//
//  Created by Kelsey Steven on 12/7/26.
//

import Foundation


extension EditProspectView {
    @Observable
    class ViewModel {
        var router: ProspectRouter
        var prospect: Prospect
        var name: String
        var emailAddress: String
        var onSave: (Prospect) -> Void
        
        init(router: ProspectRouter, prospect: Prospect, onSave: @escaping (Prospect) -> Void) {
            self.router = router
            self.prospect = prospect
            self.onSave = onSave
            
            self.name = prospect.name
            self.emailAddress = prospect.emailAddress
        }
        
        func saveProspect() {
            let toSave = prospect
            toSave.name = name
            toSave.emailAddress = emailAddress

            onSave(toSave)
            router.pop()
        }
    }
}
