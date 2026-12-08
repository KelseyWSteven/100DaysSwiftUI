//
//  ProspectsRootView.swift
//  HotProspects
//
//  Created by Kelsey Steven on 12/7/26.
//

import SwiftUI
import SwiftData


enum FilterType: String {
    case everyone = "Everyone"
    case contacted = "Contacted"
    case uncontacted = "Uncontacted"
}


struct ProspectsRootView: View {
    @Environment(\.modelContext) private var modelContext
    @State private var router = ProspectRouter()
    @State private var filter: FilterType

    
    init(filter: FilterType) {
        _filter = State(initialValue: filter)
    }
    

    var body: some View {
        NavigationStack(path: $router.path) {
            let repo = ProspectRepository(context: modelContext)
            let viewModel = ProspectsView.ViewModel(repository: repo,
                                                filter: filter)
            ProspectsView(viewModel: viewModel)
                .navigationDestination(for: Route.self) { route in
                    switch route {
                    case .detailView(let prospect):
                        let detailVM = EditProspectView.ViewModel(router: router,
                                                                  prospect: prospect) {prospect in
                            viewModel.add(prospect: prospect)
                        }
                        EditProspectView(viewModel: detailVM)
                    }
                }
        }
    }
}


#Preview(traits: .modifier(ExampleData())) {
    ProspectsRootView(filter: .everyone)
}
