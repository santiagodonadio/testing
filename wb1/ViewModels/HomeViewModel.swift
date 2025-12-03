//
//  HomeViewModel.swift
//  wb1
//
//  Created by Santiago Donadio on 11/28/25.
//

import Foundation
import Combine

class HomeViewModel: ObservableObject {

    // MARK: - Published Whiteboards
    @Published var singleBoards: [Whiteboard] = []
    @Published var sharedBoards: [Whiteboard] = []

    // Required for NavigationStack(value:)
    @Published var path: [Whiteboard] = []

    // MARK: - Init (Load real AWS boards at startup)
    init() {
        Task { await loadBoards() }
    }

    // MARK: - Load Whiteboards from AWS
    func loadBoards() async {
        do {
            // THIS MUST THROW — ensure WhiteboardService is async throws
            let boards = try await WhiteboardService.shared.fetchBoards()

            // Split boards into sections
            singleBoards = boards.filter { !$0.shared }
            sharedBoards  = boards.filter { $0.shared }

        } catch {
            print("❌ Failed to load whiteboards:", error)
        }
    }

    // MARK: - Add a new board (Instant UI update)
    func addWhiteboard(_ board: Whiteboard) {
        if board.shared {
            sharedBoards.append(board)
        } else {
            singleBoards.append(board)
        }
    }
}
