//
//  PersistenceManager.swift
//  QuestionnaireApp
//
//  Handles saving and loading questionnaire data
//

import Foundation

/// Manages persistence of questionnaire data using UserDefaults and file storage
class PersistenceManager {
    
    // MARK: - Constants
    
    private let userDefaultsKey = "saved_questionnaire"
    private let fileManager = FileManager.default
    
    // MARK: - UserDefaults Storage
    
    /// Saves the questionnaire to UserDefaults
    func saveQuestionnaire(_ questionnaire: Questionnaire) {
        do {
            let encoder = JSONEncoder()
            encoder.dateEncodingStrategy = .iso8601
            let data = try encoder.encode(questionnaire)
            UserDefaults.standard.set(data, forKey: userDefaultsKey)
        } catch {
            print("Error saving questionnaire: \(error)")
        }
    }
    
    /// Loads the questionnaire from UserDefaults
    func loadQuestionnaire() -> Questionnaire? {
        guard let data = UserDefaults.standard.data(forKey: userDefaultsKey) else {
            return nil
        }
        
        do {
            let decoder = JSONDecoder()
            decoder.dateDecodingStrategy = .iso8601
            return try decoder.decode(Questionnaire.self, from: data)
        } catch {
            print("Error loading questionnaire: \(error)")
            return nil
        }
    }
    
    /// Clears the saved questionnaire
    func clearSavedQuestionnaire() {
        UserDefaults.standard.removeObject(forKey: userDefaultsKey)
    }
    
    // MARK: - File Storage
    
    /// Gets the documents directory URL
    private var documentsDirectory: URL {
        fileManager.urls(for: .documentDirectory, in: .userDomainMask)[0]
    }
    
    /// Saves markdown content to a file and returns the URL
    func saveMarkdownFile(content: String, filename: String) -> URL? {
        let fileURL = documentsDirectory.appendingPathComponent(filename)
        
        do {
            try content.write(to: fileURL, atomically: true, encoding: .utf8)
            return fileURL
        } catch {
            print("Error saving markdown file: \(error)")
            return nil
        }
    }
    
    /// Creates a temporary file for sharing
    func createTemporaryFile(content: String, filename: String) -> URL? {
        let tempDirectory = fileManager.temporaryDirectory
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
