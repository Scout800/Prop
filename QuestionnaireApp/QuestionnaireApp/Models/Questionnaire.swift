//
//  Questionnaire.swift
//  QuestionnaireApp
//
//  Model representing a complete questionnaire with questions and answers
//

import Foundation

/// Represents a complete questionnaire
struct Questionnaire: Identifiable, Codable {
    let id: UUID
    let title: String
    let description: String?
    let questions: [Question]
    var answers: [UUID: Answer]
    let createdAt: Date
    var lastModified: Date
    
    init(
        id: UUID = UUID(),
        title: String,
        description: String? = nil,
        questions: [Question],
        answers: [UUID: Answer] = [:],
        createdAt: Date = Date(),
        lastModified: Date = Date()
    ) {
        self.id = id
        self.title = title
        self.description = description
        self.questions = questions
        self.answers = answers
        self.createdAt = createdAt
        self.lastModified = lastModified
    }
    
    /// Returns the completion percentage of the questionnaire
    var completionPercentage: Double {
        guard !questions.isEmpty else { return 0 }
        let answeredCount = questions.filter { question in
            answers[question.id]?.hasValue ?? false
        }.count
        return Double(answeredCount) / Double(questions.count) * 100
    }
    
    /// Returns true if all required questions have been answered
    var allRequiredAnswered: Bool {
        questions
            .filter { $0.isRequired }
            .allSatisfy { answers[$0.id]?.hasValue ?? false }
    }
    
    /// Returns questions grouped by section
    var questionsBySection: [(section: String?, questions: [Question])] {
        var sections: [(section: String?, questions: [Question])] = []
        var currentSection: String? = nil
        var currentQuestions: [Question] = []
        
        for question in questions {
            if question.section != currentSection {
                if !currentQuestions.isEmpty {
                    sections.append((section: currentSection, questions: currentQuestions))
                }
                currentSection = question.section
                currentQuestions = [question]
            } else {
                currentQuestions.append(question)
            }
        }
        
        if !currentQuestions.isEmpty {
            sections.append((section: currentSection, questions: currentQuestions))
        }
        
        return sections
    }
    
    /// Updates an answer and the last modified timestamp
    mutating func updateAnswer(for questionId: UUID, answer: Answer) {
        answers[questionId] = answer
        lastModified = Date()
    }
    
    /// Resets all answers
    mutating func resetAnswers() {
        answers = [:]
        lastModified = Date()
    }
}
