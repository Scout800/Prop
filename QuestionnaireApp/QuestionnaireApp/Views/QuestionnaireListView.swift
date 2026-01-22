//
//  QuestionnaireListView.swift
//  QuestionnaireApp
//
//  Displays the list of questions organized by sections
//

import SwiftUI

struct QuestionnaireListView: View {
    @EnvironmentObject var viewModel: QuestionnaireViewModel
    
    var body: some View {
        ScrollView {
            LazyVStack(spacing: 0) {
                // Description if available
                if let description = viewModel.questionnaire.description {
                    DescriptionCard(text: description)
                }
                
                // Questions by Section
                let sections = viewModel.questionnaire.questionsBySection
                
                ForEach(Array(sections.enumerated()), id: \.offset) { sectionIndex, section in
                    // Section Header
                    if let sectionName = section.section {
                        SectionHeader(title: sectionName)
                    } else if sections.count > 1 {
                        SectionHeader(title: "Section \(sectionIndex + 1)")
                    }
                    
                    // Questions
                    ForEach(Array(section.questions.enumerated()), id: \.element.id) { questionIndex, question in
                        let globalIndex = viewModel.questionnaire.questions.firstIndex(where: { $0.id == question.id }) ?? 0
                        
                        QuestionCard(
                            question: question,
                            questionNumber: globalIndex + 1,
                            answer: Binding(
                                get: { viewModel.getAnswer(for: question.id) },
                                set: { viewModel.updateAnswer(for: question.id, answer: $0) }
                            )
                        )
                        
                        if questionIndex < section.questions.count - 1 {
                            Divider()
                                .padding(.horizontal)
                        }
                    }
                }
            }
            .padding(.bottom, 20)
        }
        .background(Color(.systemGroupedBackground))
    }
}

// MARK: - Description Card

struct DescriptionCard: View {
    let text: String
    
    var body: some View {
        VStack(alignment: .leading, spacing: 8) {
            Label("About this questionnaire", systemImage: "info.circle")
                .font(.caption)
                .fontWeight(.medium)
                .foregroundColor(.blue)
            
            Text(text)
                .font(.subheadline)
                .foregroundColor(.secondary)
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding()
        .background(Color.blue.opacity(0.1))
        .cornerRadius(12)
        .padding()
    }
}

// MARK: - Section Header

struct SectionHeader: View {
    let title: String
    
    var body: some View {
        HStack {
            Text(title)
                .font(.title3)
                .fontWeight(.semibold)
                .foregroundColor(.primary)
            
            Spacer()
        }
        .padding(.horizontal)
        .padding(.top, 20)
        .padding(.bottom, 8)
    }
}

// MARK: - Preview

#Preview {
    QuestionnaireListView()
        .environmentObject(QuestionnaireViewModel())
}
