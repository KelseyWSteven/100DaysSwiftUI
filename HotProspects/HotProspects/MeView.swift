//
//  MeView.swift
//  HotProspects
//
//  Created by Kelsey Steven on 12/7/26.
//

import SwiftUI
import CoreImage.CIFilterBuiltins


struct MeView: View {
    @State private var viewModel = MeView.ViewModel()
    
    
    var body: some View {
        NavigationStack {
            Form {
                TextField("Name", text: $viewModel.name)
                    .textContentType(.name)
                    .font(.title)
                TextField("Email Address", text: $viewModel.emailAddress)
                    .textContentType(.emailAddress)
                    .font(.title)
                
                HStack {
                    Spacer()
                    Image(uiImage: viewModel.qrCode)
                        .interpolation(.none)
                        .resizable()
                        .scaledToFit()
                        .frame(width: 200, height: 200)
                        .contextMenu {
                            let preview = SharePreview("My QR Code",
                                                       image: Image(uiImage: viewModel.qrCode))
                            ShareLink(item: Image(uiImage: viewModel.qrCode),
                                      preview: preview)
                        }
                    Spacer()
                }
            }
            .navigationTitle("Your code")
            .onAppear(perform: viewModel.updateCode)
            .onChange(of: viewModel.name, viewModel.updateCode)
            .onChange(of: viewModel.emailAddress, viewModel.updateCode)
        }
    }
}

#Preview {
    MeView()
}
