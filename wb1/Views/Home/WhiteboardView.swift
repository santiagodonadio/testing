//
//  WhiteboardView.swift
//  wb1
//
//  Created by Santiago Donadio on 11/28/25.
//

import SwiftUI
import UIKit

struct WhiteboardView: View {

    @Environment(\.dismiss) private var dismiss
    let board: Whiteboard

    @StateObject private var viewModel: WhiteboardViewModel
    @State private var isFocused: Bool = true
    @State private var showSettings: Bool = false

    init(board: Whiteboard) {
        self.board = board
        _viewModel = StateObject(wrappedValue: WhiteboardViewModel(board: board))
    }

    var body: some View {
        ZStack {
            VStack(spacing: 0) {

                //--------------------------
                // HEADER
                //--------------------------
                ZStack {
                    HStack {

                        // BACK BUTTON
                        Button { dismiss() } label: {
                            Image(systemName: "chevron.left")
                                .font(.title3.weight(.semibold))
                                .foregroundColor(.primary)
                                .padding(10)
                                .background(.regularMaterial)
                                .clipShape(Circle())
                                .shadow(radius: 1)
                        }

                        Spacer()

                        // SETTINGS BUTTON
                        Button {
                            showSettings = true
                        } label: {
                            Image(systemName: "gearshape")
                                .font(.title3)
                                .foregroundColor(.primary)
                                .padding(10)
                                .background(.regularMaterial)
                                .clipShape(Circle())
                                .shadow(radius: 1)
                        }
                    }

                    // TITLE
                    Text(board.name)
                        .font(.title3.bold())
                        .foregroundColor(.primary)
                }
                .padding(.horizontal)
                .padding(.top, 8)
                .padding(.bottom, 10)

                Divider()

                //--------------------------
                // TEXT EDITOR (RichTextView)
                //--------------------------
                RichTextView(
                    text: $viewModel.text,
                    isFocused: $isFocused
                )
                .padding(.horizontal, 10)
                .padding(.top, 8)
                // Detect when the user types
                .onChange(of: viewModel.text) {
                    Task { await viewModel.handleTextChange() }
                }
            }
        }
        .background(Color(.systemBackground).ignoresSafeArea())
        .toolbar(.hidden, for: .navigationBar)

        // Fetch items when this screen appears
        .task {
            await viewModel.loadItems()
        }

        // SETTINGS SHEET
        .sheet(isPresented: $showSettings) {
            WhiteboardSettingsView(board: board)
        }
    }
}

