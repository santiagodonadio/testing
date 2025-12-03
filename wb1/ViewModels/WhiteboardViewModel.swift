//
//  WhiteboardViewModel.swift
//  wb1
//
//  Created by Santiago Donadio on 12/2/25.
//

import Foundation
import Combine

@MainActor
class WhiteboardViewModel: ObservableObject {

    @Published var text: String = ""
    @Published var items: [WhiteboardItem] = []

    private let board: Whiteboard
    private var lastSyncedText: String = ""

    init(board: Whiteboard) {
        self.board = board
    }

    // ---------------------------------------------------------
    // MARK: LOAD ITEMS FROM AWS
    // ---------------------------------------------------------
    func loadItems() async {
        do {
            let fetched = try await WhiteboardAPI.shared.fetchItems(for: board.boardId)
            self.items = fetched.sorted { $0.createdAt < $1.createdAt }
            rebuildTextFromItems()
            lastSyncedText = text
        } catch {
            print("❌ Failed to load items:", error)
        }
    }

    // ---------------------------------------------------------
    // MARK: HANDLE USER TYPING / SYNC NEW LINES
    // ---------------------------------------------------------
    func handleTextChange() async {
        let currentLines = text.split(separator: "\n").map(String.init)
        let previousLines = lastSyncedText.split(separator: "\n").map(String.init)

        // Detect newly added lines
        let newLines = currentLines.filter { !previousLines.contains($0) }

        guard !newLines.isEmpty else { return }

        print("📌 New lines to sync:", newLines)

        await addNewItemsToAWS(newLines)

        lastSyncedText = text
    }

    // ---------------------------------------------------------
    // MARK: ADD NEW LINES TO AWS
    // ---------------------------------------------------------
    private func addNewItemsToAWS(_ newLines: [String]) async {
        for line in newLines {
            do {
                let item = try await WhiteboardAPI.shared.addItem(
                    to: board.boardId,
                    content: line
                )
                items.append(item)
            } catch {
                print("❌ Failed to upload:", line, error)
            }
        }
    }

    // ---------------------------------------------------------
    // MARK: REBUILD TEXT FROM ITEMS
    // ---------------------------------------------------------
    func rebuildTextFromItems() {
        text = items.map { $0.content }.joined(separator: "\n")
        lastSyncedText = text
    }
}
