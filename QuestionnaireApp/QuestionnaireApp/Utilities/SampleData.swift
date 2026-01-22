//
//  SampleData.swift
//  QuestionnaireApp
//
//  Sample questionnaire data for demonstration
//

import Foundation

/// Contains sample questionnaire data
enum SampleData {
    
    /// A comprehensive sample questionnaire
    static let sampleQuestionnaire = Questionnaire(
        title: "Customer Feedback Survey",
        description: "Help us improve our service by sharing your experience. Your feedback is valuable and will be used to enhance our products and services.",
        questions: [
            // Personal Information Section
            Question(
                text: "What is your name?",
                type: .shortAnswer,
                isRequired: true,
                section: "Personal Information"
            ),
            Question(
                text: "What is your email address?",
                type: .shortAnswer,
                isRequired: true,
                section: "Personal Information"
            ),
            Question(
                text: "Which age group do you belong to?",
                type: .multipleChoice,
                options: ["18-24", "25-34", "35-44", "45-54", "55-64", "65+"],
                isRequired: false,
                section: "Personal Information"
            ),
            
            // Product Experience Section
            Question(
                text: "How did you hear about us?",
                type: .multipleChoice,
                options: [
                    "Social Media",
                    "Search Engine",
                    "Friend/Family Recommendation",
                    "Advertisement",
                    "Other"
                ],
                isRequired: false,
                section: "Product Experience"
            ),
            Question(
                text: "Which of our products/services have you used? (Select all that apply)",
                type: .checkbox,
                options: [
                    "Mobile App",
                    "Web Platform",
                    "Customer Support",
                    "Premium Features",
                    "API Integration"
                ],
                isRequired: false,
                section: "Product Experience"
            ),
            Question(
                text: "How would you rate your overall experience with our product?",
                type: .rating,
                isRequired: true,
                section: "Product Experience"
            ),
            Question(
                text: "What do you like most about our product?",
                type: .longAnswer,
                isRequired: false,
                section: "Product Experience"
            ),
            
            // Satisfaction Section
            Question(
                text: "Would you recommend our product to others?",
                type: .yesNo,
                isRequired: true,
                section: "Satisfaction"
            ),
            Question(
                text: "How satisfied are you with our customer support?",
                type: .rating,
                isRequired: false,
                section: "Satisfaction"
            ),
            Question(
                text: "What improvements would you suggest?",
                type: .longAnswer,
                isRequired: false,
                section: "Satisfaction"
            ),
            
            // Final Thoughts Section
            Question(
                text: "Is there anything else you'd like to share with us?",
                type: .longAnswer,
                isRequired: false,
                section: "Final Thoughts"
            ),
            Question(
                text: "May we contact you for follow-up questions?",
                type: .yesNo,
                isRequired: false,
                section: "Final Thoughts"
            )
        ]
    )
    
    /// A shorter sample questionnaire for quick testing
    static let quickSurvey = Questionnaire(
        title: "Quick Feedback",
        description: "A brief survey to gather your thoughts.",
        questions: [
            Question(
                text: "What's your name?",
                type: .shortAnswer,
                isRequired: true
            ),
            Question(
                text: "Rate your experience",
                type: .rating,
                isRequired: true
            ),
            Question(
                text: "Would you use our service again?",
                type: .yesNo,
                isRequired: true
            ),
            Question(
                text: "Any comments?",
                type: .longAnswer,
                isRequired: false
            )
        ]
    )
    
    /// An event registration questionnaire
    static let eventRegistration = Questionnaire(
        title: "Event Registration Form",
        description: "Please fill out this form to register for the upcoming event.",
        questions: [
            Question(
                text: "Full Name",
                type: .shortAnswer,
                isRequired: true,
                section: "Attendee Information"
            ),
            Question(
                text: "Email Address",
                type: .shortAnswer,
                isRequired: true,
                section: "Attendee Information"
            ),
            Question(
                text: "Phone Number",
                type: .shortAnswer,
                isRequired: false,
                section: "Attendee Information"
            ),
            Question(
                text: "Organization/Company",
                type: .shortAnswer,
                isRequired: false,
                section: "Attendee Information"
            ),
            Question(
                text: "Which sessions are you interested in? (Select all that apply)",
                type: .checkbox,
                options: [
                    "Keynote Address",
                    "Technical Workshop",
                    "Networking Session",
                    "Panel Discussion",
                    "Product Demo"
                ],
                isRequired: true,
                section: "Session Preferences"
            ),
            Question(
                text: "Do you have any dietary restrictions?",
                type: .multipleChoice,
                options: [
                    "None",
                    "Vegetarian",
                    "Vegan",
                    "Gluten-Free",
                    "Other"
                ],
                isRequired: false,
                section: "Additional Information"
            ),
            Question(
                text: "Do you require any accessibility accommodations?",
                type: .yesNo,
                isRequired: true,
                section: "Additional Information"
            ),
            Question(
                text: "If yes, please describe your accessibility needs:",
                type: .longAnswer,
                isRequired: false,
                section: "Additional Information"
            ),
            Question(
                text: "How excited are you about this event?",
                type: .rating,
                isRequired: false,
                section: "Additional Information"
            )
        ]
    )
}
