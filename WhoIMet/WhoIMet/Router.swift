//
//  Router.swift
//  WhoIMet
//
//  Created by Kelsey Steven on 12/3/26.
//

import Foundation


enum Route: Hashable {
    case createItem
    case itemDetail(Contact)
}

@Observable
@MainActor
final class Router {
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
