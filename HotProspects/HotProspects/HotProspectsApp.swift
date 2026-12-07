//
//  HotProspectsApp.swift
//  HotProspects
//
//  Created by Kelsey Steven on 12/4/26.
//

import SwiftUI
import SwiftData


@main
struct HotProspectsApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .modelContainer(for: Prospect.self)
    }
}
