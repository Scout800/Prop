//
//  ContentView.swift
//  QuestionnaireApp
//
//  Main view containing the questionnaire interface
//

import SwiftUI

struct ContentView: View {
    @EnvironmentObject var viewModel: QuestionnaireViewModel
    @State private var selectedTab = 0
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                // Progress Header
                ProgressHeader(
                    completionPercentage: viewModel.questionnaire.completionPercentage,
                    answeredCount: viewModel.answeredCount,
                    totalQuestions: viewModel.totalQuestions
                )
                
                // Main Content
                QuestionnaireListView()
            }
            .navigationTitle(viewModel.questionnaire.title)
            .navigationBarTitleDisplayMode(.large)
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button(action: { viewModel.promptReset() }) {
                        Label("Reset", systemImage: "arrow.counterclockwise")
                    }
                    .disabled(!viewModel.hasAnswers)
                }
                
                ToolbarItemGroup(placement: .navigationBarTrailing) {
                    Button(action: { viewModel.saveWithConfirmation() }) {
                        Label("Save", systemImage: "square.and.arrow.down")
                    }
                    
                    Button(action: { viewModel.prepareAndShare() }) {
                        Label("Share", systemImage: "square.and.arrow.up")
                    }
                }
            }
            .alert("Reset Questionnaire", isPresented: $viewModel.showingResetAlert) {
                Button("Cancel", role: .cancel) { }
                Button("Reset", role: .destructive) {
                    viewModel.resetQuestionnaire()
                }
            } message: {
                Text("Are you sure you want to reset all answers? This action cannot be undone.")
            }
            .alert("Saved", isPresented: $viewModel.showingSaveConfirmation) {
                Button("OK", role: .cancel) { }
            } message: {
                Text("Your progress has been saved. You can close the app and continue later.")
            }
            .sheet(isPresented: $viewModel.showingShareSheet) {
                ShareSheet(
                    content: viewModel.markdownContent,
                    filename: viewModel.getMarkdownFilename()
                )
            }
        }
    }
}

// MARK: - Progress Header

struct ProgressHeader: View {
    let completionPercentage: Double
    let answeredCount: Int
    let totalQuestions: Int
    
    var body: some View {
        VStack(spacing: 8) {
            // Progress Bar
            GeometryReader { geometry in
                ZStack(alignment: .leading) {
                    RoundedRectangle(cornerRadius: 4)
                        .fill(Color.gray.opacity(0.2))
                        .frame(height: 8)
                    
                    RoundedRectangle(cornerRadius: 4)
                        .fill(progressColor)
                        .frame(width: geometry.size.width * (completionPercentage / 100), height: 8)
                        .animation(.easeInOut(duration: 0.3), value: completionPercentage)
                }
            }
            .frame(height: 8)
            
            // Progress Text
            HStack {
                Text("\(answeredCount) of \(totalQuestions) answered")
                    .font(.caption)
                    .foregroundColor(.secondary)
                
                Spacer()
                
                Text(String(format: "%.0f%% complete", completionPercentage))
                    .font(.caption)
                    .fontWeight(.medium)
                    .foregroundColor(progressColor)
            }
        }
        .padding(.horizontal)
        .padding(.vertical, 12)
        .background(Color(.systemBackground))
    }
    
    private var progressColor: Color {
        switch completionPercentage {
        case 0..<25: return .red
        case 25..<50: return .orange
        case 50..<75: return .yellow
        case 75..<100: return .blue
        default: return .green
        }
    }
}

// MARK: - Preview

#Preview {
    ContentView()
        .environmentObject(QuestionnaireViewModel())
}
