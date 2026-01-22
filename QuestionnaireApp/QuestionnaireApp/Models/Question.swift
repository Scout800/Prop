//
//  Question.swift
//  QuestionnaireApp
//
//  Model representing a single question in the questionnaire
//

import Foundation

/// Represents the type of question and how it should be answered
enum QuestionType: String, Codable, CaseIterable {
    case shortAnswer = "short_answer"
    case longAnswer = "long_answer"
    case multipleChoice = "multiple_choice"
    case checkbox = "checkbox"
    case rating = "rating"
    case yesNo = "yes_no"
    
    var displayName: String {
        switch self {
        case .shortAnswer: return "Short Answer"
        case .longAnswer: return "Long Answer"
        case .multipleChoice: return "Multiple Choice"
        case .checkbox: return "Checkbox (Multiple Select)"
        case .rating: return "Rating (1-5)"
        case .yesNo: return "Yes/No"
        }
    }
}

/// Represents a single question in the questionnaire
struct Question: Identifiable, Codable, Hashable {
    let id: UUID
    let text: String
    let type: QuestionType
    let options: [String]? // For multiple choice and checkbox questions
    let isRequired: Bool
    let section: String?
    
    init(
        id: UUID = UUID(),
        text: String,
        type: QuestionType,
        options: [String]? = nil,
        isRequired: Bool = false,
        section: String? = nil
    ) {
        self.id = id
        self.text = text
        self.type = type
        self.options = options
        self.isRequired = isRequired
        self.section = section
    }
}

/// Represents the user's answer to a question
struct Answer: Codable, Hashable {
    var textValue: String?
    var selectedOptions: Set<String>?
    var ratingValue: Int?
    var boolValue: Bool?
    
    init(
        textValue: String? = nil,
        selectedOptions: Set<String>? = nil,
        ratingValue: Int? = nil,
        boolValue: Bool? = nil
    ) {
        self.textValue = textValue
        self.selectedOptions = selectedOptions
        self.ratingValue = ratingValue
        self.boolValue = boolValue
    }
    
    /// Returns true if the answer has any value
    var hasValue: Bool {
        if let text = textValue, !text.isEmpty { return true }
        if let options = selectedOptions, !options.isEmpty { return true }
        if ratingValue != nil { return true }
        if boolValue != nil { return true }
        return false
    }
    
    /// Converts the answer to a display string
    func toDisplayString() -> String {
        if let text = textValue, !text.isEmpty {
            return text
        }
        if let options = selectedOptions, !options.isEmpty {
            return options.sorted().joined(separator: ", ")
        }
        if let rating = ratingValue {
            return String(repeating: "★", count: rating) + String(repeating: "☆", count: 5 - rating)
        }
        if let bool = boolValue {
            return bool ? "Yes" : "No"
        }
        return "(No answer)"
    }
}
