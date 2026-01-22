//
//  QuestionnaireApp.swift
//  QuestionnaireApp
//
//  A SwiftUI app for filling out questionnaires and sharing them as markdown
//

import SwiftUI

@main
struct QuestionnaireApp: App {
    @StateObject private var viewModel = QuestionnaireViewModel()
    
    var body: some Scene {
        WindowGroup {
            ContentView()
                .environmentObject(viewModel)
        }
    }
}
