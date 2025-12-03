//
//  WhiteboardView.swift
//  wb1
//
//  Created by Santiago Donadio on 11/28/25.
//

import SwiftUI

struct WhiteboardView: View {
    @State private var lines: [[CGPoint]] = []
    @State private var currentLine: [CGPoint] = []
    
    var body: some View {
        ZStack {
            Color.white.ignoresSafeArea()
            
            Canvas { context, size in
                for line in lines {
                    var path = Path()
                    if let first = line.first {
                        path.move(to: first)
                        for p in line.dropFirst() {
                            path.addLine(to: p)
                        }
                        context.stroke(path, with: .color(.black), lineWidth: 3)
                    }
                }
                
                var live = Path()
                if let first = currentLine.first {
                    live.move(to: first)
                    for p in currentLine.dropFirst() {
                        live.addLine(to: p)
                    }
                    context.stroke(live, with: .color(.gray), lineWidth: 3)
                }
            }
            .gesture(
                DragGesture()
                    .onChanged { value in
                        currentLine.append(value.location)
                    }
                    .onEnded { value in
                        lines.append(currentLine)
                        currentLine = []
                    }
            )
        }
    }
}

#Preview {
    WhiteboardView()
}
