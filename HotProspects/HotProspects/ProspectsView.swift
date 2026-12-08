//
//  ProspectsView.swift
//  HotProspects
//
//  Created by Kelsey Steven on 12/7/26.
//

import SwiftUI
import SwiftData
import CodeScanner
import AVFoundation
import UserNotifications


struct ProspectsView: View {
    @State private var viewModel: ProspectsView.ViewModel
    
    
    init(viewModel: ProspectsView.ViewModel) {
        _viewModel = State(initialValue: viewModel)
    }
    
    
    var body: some View {
        NavigationStack {
            List(viewModel.prospects, selection: $viewModel.selectedProspects) { prospect in
                ProspectRowView(prospect: prospect,
                                showIcon: viewModel.showRowIcon,
                                uncontactedIcon: viewModel.uncontactedIcon,
                                contactedIcon: viewModel.contactedIcon)
                    .tag(prospect)
                    .swipeActions {
                        Button("Delete", systemImage: "trash", role: .destructive) {
                            viewModel.delete(prospect: prospect)
                        }
                        
                        if prospect.isContacted {
                            Button("Mark Uncontacted", systemImage: viewModel.uncontactedIcon) {
                                prospect.isContacted.toggle()
                            }
                            .tint(.blue)
                            
                        } else {
                            Button("Mark Contacted", systemImage: viewModel.contactedIcon) {
                                prospect.isContacted.toggle()
                            }
                            .tint(.green)
                            
                            Button("Remind me", systemImage: "bell") {
                                viewModel.addNotification(for: prospect)
                            }
                            .tint(.orange)
                        }
                    }
                    
            }
                .navigationTitle(viewModel.title)
                .toolbar {
                    ToolbarItem(placement: .topBarTrailing) {
                        Button("Scan", systemImage: "qrcode.viewfinder") {
                            viewModel.isShowingScanner = true
                        }
                    }
                    
                    ToolbarItem(placement: .topBarLeading) {
                        EditButton()
                    }
                }
                .safeAreaBar(edge: .bottom) {
                    if viewModel.selectedProspects.isEmpty == false {
                        Button("Delete Selected", action: viewModel.deleteSelected)
                            .padding(.bottom)
                    }
                }
                .sheet(isPresented: $viewModel.isShowingScanner) {
                    CodeScannerView(codeTypes: [.qr],
                                    simulatedData: viewModel.simulatedData,
                                    completion: viewModel.handleScan)
                }
                .onAppear {
                    viewModel.loadProspects()
                }
        }
    }
}


#Preview(traits: .modifier(ExampleData())) {
    @Previewable @Environment(\.modelContext) var modelContext
    let repo = ProspectRepository(context: modelContext)
    let viewModel = ProspectsView.ViewModel(repository: repo, filter: .everyone)
    
    ProspectsView(viewModel: viewModel)
}
