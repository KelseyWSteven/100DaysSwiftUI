//
//  EditProspectView.swift
//  HotProspects
//
//  Created by Kelsey Steven on 12/7/26.
//

import SwiftUI
import SwiftData


struct EditProspectView: View {
    @State private var viewModel: EditProspectView.ViewModel
    
    init(viewModel: EditProspectView.ViewModel) {
        _viewModel = State(initialValue: viewModel)
    }
    
    var body: some View {
        VStack {
            Form {
                TextField("Name", text: $viewModel.name)
                TextField("Email Address", text: $viewModel.emailAddress)
            }
        }
        .navigationTitle("Edit Contact")
        .toolbar {
            Button("Save Contact", action: viewModel.saveProspect)
        }
    }
}


#Preview(traits: .modifier(ExampleData())) {
    @Previewable @Query var prospects: [Prospect]
    let viewModel = EditProspectView.ViewModel(router: ProspectRouter(),
                                               prospect: prospects.first!,
                                               onSave: { prospect in })
    EditProspectView(viewModel: viewModel)
}
