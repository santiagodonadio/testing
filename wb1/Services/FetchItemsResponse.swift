//
//  FetchItemsResponse.swift
//  wb1
//
//  Created by Santiago Donadio on 12/2/25.
//

import Foundation

struct FetchItemsResponse: Codable {
    let message: String
    let boardId: String
    let items: [WhiteboardItem]
}
