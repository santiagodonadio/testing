//
//  AddItemResponse.swift
//  wb1
//
//  Created by Santiago Donadio on 12/2/25.
//

import Foundation

struct AddItemResponse: Codable {
    let message: String
    let boardId: String
    let itemId: String
    let content: String
    let createdAt: String
}

