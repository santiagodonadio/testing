//
//  RichTextView.swift
//  wb1
//
//  Created by Santiago Donadio on 12/2/25.
//

import SwiftUI
import UIKit

struct RichTextView: UIViewRepresentable {

    @Binding var text: String
    @Binding var isFocused: Bool

    func makeCoordinator() -> Coordinator {
        Coordinator(self)
    }

    func makeUIView(context: Context) -> UITextView {
        let tv = UITextView()

        tv.text = text
        tv.font = UIFont.systemFont(ofSize: 18)
        tv.backgroundColor = .clear
        tv.textColor = UIColor.label
        tv.isScrollEnabled = true
        tv.alwaysBounceVertical = true
        tv.keyboardDismissMode = .interactive
        tv.textContainerInset = UIEdgeInsets(top: 8, left: 0, bottom: 40, right: 0)

        tv.delegate = context.coordinator
        return tv
    }

    func updateUIView(_ uiView: UITextView, context: Context) {

        // Prevent flicker / infinite loops:
        // Only update if SwiftUI text changed from AWS
        if uiView.text != text {
            uiView.text = text
        }

        // Keep correct color in light/dark mode
        uiView.textColor = UIColor.label

        // Handle focus (become or resign)
        if isFocused {
            if !uiView.isFirstResponder {
                uiView.becomeFirstResponder()
            }
        } else {
            if uiView.isFirstResponder {
                uiView.resignFirstResponder()
            }
        }
    }

    class Coordinator: NSObject, UITextViewDelegate {

        var parent: RichTextView

        init(_ parent: RichTextView) {
            self.parent = parent
        }

        func textViewDidChange(_ tv: UITextView) {
            // Avoid triggering unnecessary updates
            if parent.text != tv.text {
                parent.text = tv.text
            }
        }

        func textViewDidBeginEditing(_ tv: UITextView) {
            parent.isFocused = true
        }

        func textViewDidEndEditing(_ tv: UITextView) {
            parent.isFocused = false
        }
    }
}

