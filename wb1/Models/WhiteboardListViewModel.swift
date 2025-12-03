//
//  WhiteboardListViewModel.swift
//  wb1
//
//  Created by Santiago Donadio on 12/2/25.
//

import Foundation
import Combine

@MainActor
class WhiteboardListViewModel: ObservableObject {
    
    @Published var boards: [Whiteboard] = []
    
    func loadBoards() async {
        boards = await WhiteboardService.shared.fetchBoards()
    }
}
