//
//  WhiteboardService.swift
//  wb1
//
//  Created by Santiago Donadio on 12/2/25.
//

import Foundation

final class WhiteboardService {
    
    static let shared = WhiteboardService()
    private init() {}
    
    // ---------------------------------------------------------
    // MARK: - CREATE WHITEBOARD (AWS)
    // ---------------------------------------------------------
    func createWhiteboard(name: String, isShared: Bool) async throws -> Whiteboard {
        let board = try await WhiteboardAPI.shared.createWhiteboard(
            name: name,
            shared: isShared
        )
        return board
    }
    
    // ---------------------------------------------------------
    // MARK: - FETCH WHITEBOARDS (AWS)
    // ---------------------------------------------------------
    func fetchBoards() async -> [Whiteboard] {
        do {
            let boards = try await WhiteboardAPI.shared.fetchBoards()
            return boards
        } catch {
            print("❌ Failed to fetch boards:", error)
            return []
        }
    }
    
    // (These are not used by your ViewModel right now, but kept for completeness.)
    
    // ---------------------------------------------------------
    // MARK: - FETCH ITEMS FOR A BOARD
    // ---------------------------------------------------------
    func fetchItems(boardId: String) async -> [WhiteboardItem] {
        do {
            let items = try await WhiteboardAPI.shared.fetchItems(for: boardId)
            return items
        } catch {
            print("❌ Failed to fetch items for board:", boardId, error)
            return []
        }
    }
    
    // ---------------------------------------------------------
    // MARK: - ADD ITEM TO BOARD
    // ---------------------------------------------------------
    func addItem(boardId: String, content: String) async -> WhiteboardItem? {
        do {
            let item = try await WhiteboardAPI.shared.addItem(to: boardId, content: content)
            return item
        } catch {
            print("❌ Failed to add item:", error)
            return nil
        }
    }
}
