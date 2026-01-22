//
//  QuestionnaireViewModel.swift
//  QuestionnaireApp
//
//  ViewModel managing questionnaire state, persistence, and sharing
//

import Foundation
import SwiftUI

@MainActor
class QuestionnaireViewModel: ObservableObject {
    // MARK: - Published Properties
    
    @Published var questionnaire: Questionnaire
    @Published var showingShareSheet = false
    @Published var showingResetAlert = false
    @Published var showingSaveConfirmation = false
    @Published var markdownContent: String = ""
    
    // MARK: - Private Properties
    
    private let persistenceManager = PersistenceManager()
    private let markdownExporter = MarkdownExporter()
    
    // MARK: - Initialization
    
    init() {
        // Try to load saved questionnaire, otherwise use sample
        if let savedQuestionnaire = PersistenceManager().loadQuestionnaire() {
            self.questionnaire = savedQuestionnaire
        } else {
            self.questionnaire = SampleData.sampleQuestionnaire
        }
    }
    
    // MARK: - Answer Management
    
    /// Updates the answer for a specific question
    func updateAnswer(for questionId: UUID, answer: Answer) {
        questionnaire.updateAnswer(for: questionId, answer: answer)
        // Auto-save after each answer
        saveQuestionnaire()
    }
    
    /// Gets the current answer for a question
    func getAnswer(for questionId: UUID) -> Answer {
        questionnaire.answers[questionId] ?? Answer()
    }
    
    // MARK: - Persistence
    
    /// Saves the current questionnaire state
    func saveQuestionnaire() {
        persistenceManager.saveQuestionnaire(questionnaire)
    }
    
    /// Manually save and show confirmation
    func saveWithConfirmation() {
        saveQuestionnaire()
        showingSaveConfirmation = true
    }
    
    // MARK: - Reset
    
    /// Shows the reset confirmation alert
    func promptReset() {
        showingResetAlert = true
    }
    
    /// Resets all answers in the questionnaire
    func resetQuestionnaire() {
        questionnaire.resetAnswers()
        saveQuestionnaire()
    }
    
    // MARK: - Share
    
    /// Prepares markdown content and shows share sheet
    func prepareAndShare() {
        markdownContent = markdownExporter.export(questionnaire)
        showingShareSheet = true
    }
    
    /// Gets the markdown filename for sharing
    func getMarkdownFilename() -> String {
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "yyyy-MM-dd"
        let dateString = dateFormatter.string(from: Date())
        let sanitizedTitle = questionnaire.title
            .replacingOccurrences(of: " ", with: "_")
            .replacingOccurrences(of: "/", with: "-")
        return "\(sanitizedTitle)_\(dateString).md"
    }
    
    // MARK: - Computed Properties
    
    /// Returns the completion percentage as a formatted string
    var completionText: String {
        String(format: "%.0f%% Complete", questionnaire.completionPercentage)
    }
    
    /// Returns true if the questionnaire has any answers
    var hasAnswers: Bool {
        questionnaire.answers.values.contains { $0.hasValue }
    }
    
    /// Returns the number of answered questions
    var answeredCount: Int {
        questionnaire.questions.filter { question in
            questionnaire.answers[question.id]?.hasValue ?? false
        }.count
    }
    
    /// Returns the total number of questions
    var totalQuestions: Int {
        questionnaire.questions.count
    }
}
