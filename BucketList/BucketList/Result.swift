//
//  Result.swift
//  BucketList
//
//  Created by Kelsey Steven on 11/25/26.
//

import Foundation


struct Result: Codable {
    let query: Query
}

struct Query: Codable {
    let pages: [Int: Page]
}

struct Page: Codable, Identifiable, Comparable {
    enum CodingKeys: String, CodingKey {
        case id = "pageid"
        case title
        case terms
    }

    let id: Int
    let title: String
    let terms: [String: [String]]?
    
    var description: String {
        terms?["description"]?.first ?? "No information"
    }
    
    
    static func <(lhs: Page, rhs: Page) -> Bool {
        lhs.title < rhs.title
    }
    
    static var example: Page {
        Page(id: 1,
             title: "Wiki Title",
             terms: [String: [String]]())
    }
}
