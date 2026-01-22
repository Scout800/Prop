//
//  QuestionCard.swift
//  QuestionnaireApp
//
//  Card view for displaying and answering individual questions
//

import SwiftUI

struct QuestionCard: View {
    let question: Question
    let questionNumber: Int
    @Binding var answer: Answer
    
    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            // Question Header
            HStack(alignment: .top, spacing: 8) {
                Text("\(questionNumber).")
                    .font(.headline)
                    .foregroundColor(.secondary)
                    .frame(width: 30, alignment: .trailing)
                
                VStack(alignment: .leading, spacing: 4) {
                    Text(question.text)
                        .font(.headline)
                        .fontWeight(.medium)
                        .fixedSize(horizontal: false, vertical: true)
                    
                    if question.isRequired {
                        Text("Required")
                            .font(.caption)
                            .foregroundColor(.red)
                    }
                }
            }
            
            // Answer Input
            VStack(alignment: .leading, spacing: 8) {
                answerView
            }
            .padding(.leading, 38)
        }
        .padding()
        .background(Color(.systemBackground))
    }
    
    @ViewBuilder
    private var answerView: some View {
        switch question.type {
        case .shortAnswer:
            ShortAnswerView(text: Binding(
                get: { answer.textValue ?? "" },
                set: { answer.textValue = $0 }
            ))
            
        case .longAnswer:
            LongAnswerView(text: Binding(
                get: { answer.textValue ?? "" },
                set: { answer.textValue = $0 }
            ))
            
        case .multipleChoice:
            MultipleChoiceView(
                options: question.options ?? [],
                selectedOption: Binding(
                    get: { answer.selectedOptions?.first },
                    set: { newValue in
                        if let value = newValue {
                            answer.selectedOptions = [value]
                        } else {
                            answer.selectedOptions = nil
                        }
                    }
                )
            )
            
        case .checkbox:
            CheckboxView(
                options: question.options ?? [],
                selectedOptions: Binding(
                    get: { answer.selectedOptions ?? [] },
                    set: { answer.selectedOptions = $0 }
                )
            )
            
        case .rating:
            RatingView(rating: Binding(
                get: { answer.ratingValue ?? 0 },
                set: { answer.ratingValue = $0 > 0 ? $0 : nil }
            ))
            
        case .yesNo:
            YesNoView(value: Binding(
                get: { answer.boolValue },
                set: { answer.boolValue = $0 }
            ))
        }
    }
}

// MARK: - Short Answer View

struct ShortAnswerView: View {
    @Binding var text: String
    
    var body: some View {
        TextField("Enter your answer", text: $text)
            .textFieldStyle(RoundedBorderTextFieldStyle())
    }
}

// MARK: - Long Answer View

struct LongAnswerView: View {
    @Binding var text: String
    @FocusState private var isFocused: Bool
    
    var body: some View {
        ZStack(alignment: .topLeading) {
            TextEditor(text: $text)
                .focused($isFocused)
                .frame(minHeight: 100, maxHeight: 200)
                .padding(4)
                .background(Color(.systemGray6))
                .cornerRadius(8)
                .overlay(
                    RoundedRectangle(cornerRadius: 8)
                        .stroke(Color(.systemGray4), lineWidth: 1)
                )
            
            if text.isEmpty && !isFocused {
                Text("Enter your detailed answer...")
                    .foregroundColor(.gray)
                    .padding(.horizontal, 8)
                    .padding(.vertical, 12)
                    .allowsHitTesting(false)
            }
        }
    }
}

// MARK: - Multiple Choice View

struct MultipleChoiceView: View {
    let options: [String]
    @Binding var selectedOption: String?
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            ForEach(options, id: \.self) { option in
                Button(action: {
                    if selectedOption == option {
                        selectedOption = nil
                    } else {
                        selectedOption = option
                    }
                }) {
                    HStack(spacing: 12) {
                        Image(systemName: selectedOption == option ? "circle.inset.filled" : "circle")
                            .foregroundColor(selectedOption == option ? .blue : .gray)
                            .font(.title3)
                        
                        Text(option)
                            .foregroundColor(.primary)
                        
                        Spacer()
                    }
                    .padding(.vertical, 8)
                    .padding(.horizontal, 12)
                    .background(
                        RoundedRectangle(cornerRadius: 8)
                            .fill(selectedOption == option ? Color.blue.opacity(0.1) : Color(.systemGray6))
                    )
                }
                .buttonStyle(PlainButtonStyle())
            }
        }
    }
}

// MARK: - Checkbox View

struct CheckboxView: View {
    let options: [String]
    @Binding var selectedOptions: Set<String>
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            ForEach(options, id: \.self) { option in
                Button(action: {
                    if selectedOptions.contains(option) {
                        selectedOptions.remove(option)
                    } else {
                        selectedOptions.insert(option)
                    }
                }) {
                    HStack(spacing: 12) {
                        Image(systemName: selectedOptions.contains(option) ? "checkmark.square.fill" : "square")
                            .foregroundColor(selectedOptions.contains(option) ? .blue : .gray)
                            .font(.title3)
                        
                        Text(option)
                            .foregroundColor(.primary)
                        
                        Spacer()
                    }
                    .padding(.vertical, 8)
                    .padding(.horizontal, 12)
                    .background(
                        RoundedRectangle(cornerRadius: 8)
                            .fill(selectedOptions.contains(option) ? Color.blue.opacity(0.1) : Color(.systemGray6))
                    )
                }
                .buttonStyle(PlainButtonStyle())
            }
        }
    }
}

// MARK: - Rating View

struct RatingView: View {
    @Binding var rating: Int
    
    var body: some View {
        HStack(spacing: 8) {
            ForEach(1...5, id: \.self) { star in
                Button(action: {
                    if rating == star {
                        rating = 0
                    } else {
                        rating = star
                    }
                }) {
                    Image(systemName: star <= rating ? "star.fill" : "star")
                        .font(.title)
                        .foregroundColor(star <= rating ? .yellow : .gray)
                }
                .buttonStyle(PlainButtonStyle())
            }
            
            Spacer()
            
            if rating > 0 {
                Text("\(rating)/5")
                    .font(.subheadline)
                    .foregroundColor(.secondary)
            }
        }
    }
}

// MARK: - Yes/No View

struct YesNoView: View {
    @Binding var value: Bool?
    
    var body: some View {
        HStack(spacing: 16) {
            Button(action: {
                value = value == true ? nil : true
            }) {
                HStack {
                    Image(systemName: value == true ? "checkmark.circle.fill" : "circle")
                        .foregroundColor(value == true ? .green : .gray)
                    Text("Yes")
                        .foregroundColor(.primary)
                }
                .padding(.vertical, 10)
                .padding(.horizontal, 20)
                .background(
                    RoundedRectangle(cornerRadius: 8)
                        .fill(value == true ? Color.green.opacity(0.1) : Color(.systemGray6))
                )
                .overlay(
                    RoundedRectangle(cornerRadius: 8)
                        .stroke(value == true ? Color.green : Color.clear, lineWidth: 2)
                )
            }
            .buttonStyle(PlainButtonStyle())
            
            Button(action: {
                value = value == false ? nil : false
            }) {
                HStack {
                    Image(systemName: value == false ? "xmark.circle.fill" : "circle")
                        .foregroundColor(value == false ? .red : .gray)
                    Text("No")
                        .foregroundColor(.primary)
                }
                .padding(.vertical, 10)
                .padding(.horizontal, 20)
                .background(
                    RoundedRectangle(cornerRadius: 8)
                        .fill(value == false ? Color.red.opacity(0.1) : Color(.systemGray6))
                )
                .overlay(
                    RoundedRectangle(cornerRadius: 8)
                        .stroke(value == false ? Color.red : Color.clear, lineWidth: 2)
                )
            }
            .buttonStyle(PlainButtonStyle())
            
            Spacer()
        }
    }
}

// MARK: - Preview

#Preview {
    ScrollView {
        VStack(spacing: 20) {
            QuestionCard(
                question: Question(text: "What is your name?", type: .shortAnswer, isRequired: true),
                questionNumber: 1,
                answer: .constant(Answer())
            )
            
            QuestionCard(
                question: Question(text: "Tell us about yourself", type: .longAnswer),
                questionNumber: 2,
                answer: .constant(Answer())
            )
            
            QuestionCard(
                question: Question(
                    text: "What is your favorite color?",
                    type: .multipleChoice,
                    options: ["Red", "Blue", "Green", "Yellow"]
                ),
                questionNumber: 3,
                answer: .constant(Answer(selectedOptions: ["Blue"]))
            )
            
            QuestionCard(
                question: Question(text: "Rate your experience", type: .rating),
                questionNumber: 4,
                answer: .constant(Answer(ratingValue: 4))
            )
            
            QuestionCard(
                question: Question(text: "Would you recommend us?", type: .yesNo),
                questionNumber: 5,
                answer: .constant(Answer(boolValue: true))
            )
        }
    }
}
