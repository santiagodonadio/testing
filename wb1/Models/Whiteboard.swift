//
//  Whiteboard.swift
//  wb1
//
//  Created by Santiago Donadio on 11/28/25.
//

import Foundation

struct Whiteboard: Identifiable, Hashable, Codable {

    // Local ID used by SwiftUI
    var id: String { boardId }

    // Backend ID (partition key in DynamoDB)
    let boardId: String

    // Display name
    var name: String

    // Whether the board is shared
    var shared: Bool

    // When the board was created
    var createdAt: String?
}

