//
//  CreateWhiteboardResponse.swift
//  wb1
//
//  Created by Santiago Donadio on 12/2/25.
//

import Foundation

struct CreateWhiteboardResponse: Codable {
    let boardId: String
    let name: String
    let createdAt: String
    let members: [String]?
}
