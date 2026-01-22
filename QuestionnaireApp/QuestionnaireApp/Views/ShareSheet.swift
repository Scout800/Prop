//
//  ShareSheet.swift
//  QuestionnaireApp
//
//  iOS share sheet wrapper for sharing markdown content
//

import SwiftUI
import UIKit

/// UIViewControllerRepresentable wrapper for UIActivityViewController
struct ShareSheet: UIViewControllerRepresentable {
    let content: String
    let filename: String
    
    func makeUIViewController(context: Context) -> UIActivityViewController {
        // Create a temporary file with the markdown content
        let tempURL = createTemporaryFile()
        
        // Create activity items
        var activityItems: [Any] = []
        
        if let url = tempURL {
            activityItems.append(url)
        } else {
            // Fallback to sharing text content directly
            activityItems.append(content)
        }
        
        // Create the activity view controller
        let activityVC = UIActivityViewController(
            activityItems: activityItems,
            applicationActivities: nil
        )
        
        // Exclude some activity types that don't make sense for markdown
        activityVC.excludedActivityTypes = [
            .assignToContact,
            .addToReadingList,
            .openInIBooks,
            .markupAsPDF
        ]
        
        // Cleanup temp file after sharing
        activityVC.completionWithItemsHandler = { _, _, _, _ in
            if let url = tempURL {
                try? FileManager.default.removeItem(at: url)
            }
        }
        
        return activityVC
    }
    
    func updateUIViewController(_ uiViewController: UIActivityViewController, context: Context) {
        // No updates needed
    }
    
    /// Creates a temporary file with the markdown content
    private func createTemporaryFile() -> URL? {
        let tempDirectory = FileManager.default.temporaryDirectory
        let fileURL = tempDirectory.appendingPathComponent(filename)
        
        do {
            try content.write(to: fileURL, atomically: true, encoding: .utf8)
            return fileURL
        } catch {
            print("Error creating temporary file: \(error)")
            return nil
        }
    }
}

// MARK: - Share Button Component

/// A reusable share button that handles markdown sharing
struct ShareButton: View {
    let content: String
    let filename: String
    @State private var showingShareSheet = false
    
    var body: some View {
        Button(action: { showingShareSheet = true }) {
            Label("Share as Markdown", systemImage: "square.and.arrow.up")
        }
        .sheet(isPresented: $showingShareSheet) {
            ShareSheet(content: content, filename: filename)
        }
    }
}

// MARK: - Preview

#Preview {
    VStack {
        ShareButton(
            content: "# Sample Markdown\n\nThis is a test.",
            filename: "test.md"
        )
    }
}
