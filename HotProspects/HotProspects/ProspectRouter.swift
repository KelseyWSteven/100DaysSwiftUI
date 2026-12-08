//
//  ProspectRouter.swift
//  HotProspects
//
//  Created by Kelsey Steven on 12/7/26.
//

import Foundation


enum Route: Hashable {
    case detailView(Prospect)
}

@Observable
@MainActor
final class ProspectRouter {
    var path: [Route] = []
    
    func push(_ route: Route) {
        path.append(route)
    }
    func pop() {
        _ = path.popLast()
    }
    func popToRoot() {
        path.removeAll()
    }
    func setPath(_ newPath: [Route]) {
        path = newPath
    }
}
