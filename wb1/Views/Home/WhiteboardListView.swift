//
//  WhiteboardListView.swift
//  wb1
//
//  Created by Santiago Donadio on 12/2/25.
//

import SwiftUI

struct WhiteboardListView: View {
    
    // Use your real app-wide view model
    @StateObject private var viewModel = HomeViewModel()
    @State private var showingAddSheet = false
    
    var body: some View {
        NavigationStack {
            
            VStack {
                if viewModel.singleBoards.isEmpty && viewModel.sharedBoards.isEmpty {
                    ContentUnavailableView(
                        "No Whiteboards",
                        systemImage: "rectangle.on.rectangle.slash",
                        description: Text("Create your first board to get started.")
                    )
                } else {
                    List {
                        // SECTION 1 — My Boards
                        if !viewModel.singleBoards.isEmpty {
                            Section("My Boards") {
                                ForEach(viewModel.singleBoards) { board in
                                    NavigationLink(value: board) {
                                        VStack(alignment: .leading) {
                                            Text(board.name)
                                                .font(.headline)
                                            Text(board.boardId)
                                                .font(.caption2)
                                                .foregroundColor(.gray)
                                        }
                                    }
                                }
                            }
                        }
                        
                        // SECTION 2 — Shared Boards
                        if !viewModel.sharedBoards.isEmpty {
                            Section("Shared With Me") {
                                ForEach(viewModel.sharedBoards) { board in
                                    NavigationLink(value: board) {
                                        VStack(alignment: .leading) {
                                            Text(board.name)
                                                .font(.headline)
                                            Text(board.boardId)
                                                .font(.caption2)
                                                .foregroundColor(.gray)
                                        }
                                    }
                                }
                            }
                        }
                    }
                }
            }
            
            .navigationTitle("Whiteboards")
            
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button {
                        showingAddSheet = true
                    } label: {
                        Image(systemName: "plus")
                            .font(.title2)
                    }
                }
            }
            
            .sheet(isPresented: $showingAddSheet) {
                AddWhiteboardView()
                    .onDisappear {
                        Task { await viewModel.loadBoards() }
                    }
            }
            
            .task {
                await viewModel.loadBoards()
            }
        }
    }
}

#Preview {
    WhiteboardListView()
}

