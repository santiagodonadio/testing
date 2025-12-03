//
//  WhiteboardItem.swift
//  wb1
//
//  Created by Santiago Donadio on 12/2/25.
//

import Foundation

struct WhiteboardItem: Identifiable, Codable, Hashable {
    var id = UUID()             // Local app ID
    let boardId: String         // From backend
    let itemId: String          // From backend
    let content: String
    let createdAt: String
}
