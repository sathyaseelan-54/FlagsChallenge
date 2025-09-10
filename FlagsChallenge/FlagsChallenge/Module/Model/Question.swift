//
//  Question.swift
//  FlagsChallenge
//
//  Created by Sathya on 10/09/25.
//

import Foundation
import CoreData

struct QuestionResponse: Codable {
    let questions: [Question]
}

struct Question: Codable {
    let answer_id: Int
    let countries: [Country]
    let country_code: String
}

struct Country: Codable, Identifiable {
    let country_name: String
    let id: Int
}

struct FlagQuestionLoader {
   static func loadData() -> [Question] {
        guard let url = Bundle.main.url(forResource: "Questions", withExtension: "json") else {
            print("Error: not found in bundle")
            return []
        }
        do {
            let data = try Data(contentsOf: url)
            let json = try JSONDecoder().decode(QuestionResponse.self, from: data)
            if json.questions.isEmpty {
                print("Warning: No Data Found")
            }
            return json.questions
        } catch {
            print("Error decoding: \(error.localizedDescription)")
            return []
        }
    }
}


