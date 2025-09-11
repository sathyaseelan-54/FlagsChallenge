//
//  GameViewModel.swift
//  FlagsChallenge
//
//  Created by Sathya on 10/09/25.
//

import Foundation
import SwiftUI
import CoreData

class GameViewModel: ObservableObject {
    
    @Published var selectedOption: Int?
    @Published var isCorrect: Bool?
    @Published var score = 0
    @Published var timerValue = 30
    @Published var questionNum = 0
    @Published var remainingTime: Int = 30
    @Published var gameState: GameState = .playing
    @Published var shouldShowCorrectAnswer = false
    @Published var shouldNavigateToSchedule = false
    private let answeredResultsKey = "FlagsChallenge_answeredResults_v1"
    
    var correctAnswerId: Int {
        questions[questionNum].answer_id
    }
    private var timer: Timer?
    private let totalQuestions = 30
    private let questions: [Question]
    private let context: NSManagedObjectContext
    
    init(context: NSManagedObjectContext) {
        self.questions = FlagQuestionLoader.loadData()
        self.context = context
        loadProgress()
        startTimer()
    }
    
    private func loadProgress() {
        let request = NSFetchRequest<NSFetchRequestResult>(entityName: "GameProgress")
        do {
            let results = try context.fetch(request) as? [GameProgress]
            if let progress = results?.first {
                questionNum = Int(progress.questionNum)
                score = Int(progress.score)
                remainingTime = Int(progress.remainingTime)
                timerValue = remainingTime
            }
        } catch {
            print("Error loading progress: \(error)")
        }
    }
    
    private func savePlayData() {
        let request = NSFetchRequest<NSFetchRequestResult>(entityName: "GameProgress")
        do {
            let results = try context.fetch(request) as? [GameProgress]
            let progress = results?.first ?? GameProgress(context: context)
            progress.questionNum = Int64(questionNum)
            progress.score = Int64(score)
            progress.remainingTime = Int64(remainingTime)
            try context.save()
        } catch {
            print("Error saving progress: \(error)")
        }
    }
    
    func getFlagImage() -> String {
        guard let question = getCurrentQuestion() else { return "" }
        return question.country_code
    }
    
    func startTimer() {
        timer?.invalidate()
        timerValue = 30
        gameState = .playing
        
        timer = Timer.scheduledTimer(withTimeInterval: 1.0, repeats: true) { [weak self] _ in
            guard let self = self else { return }
            
            if self.timerValue > 0 {
                self.timerValue -= 1
            }
            
            if self.timerValue == 0 && self.gameState == .playing {
                self.isCorrect = false
                self.self.shouldShowCorrectAnswer = true
                self.gameState = .showingResult
                self.savePlayData()
                self.timerValue = 10
            }
            else if self.timerValue == 0 && self.gameState == .showingResult {
                self.timer?.invalidate()
                self.moveToNextQuestion()
            }
        }
    }
    
    func selectOption(_ id: Int) {
        guard gameState == .playing else { return }
        
        selectedOption = id
        isCorrect = (id == questions[questionNum].answer_id)
        if isCorrect == true {
            score += 1
        }
        gameState = .showingResult
        savePlayData()
        timerValue = 10
    }
    
    func moveToNextQuestion() {
        selectedOption = nil
        isCorrect = nil
        shouldShowCorrectAnswer = false
        if questionNum < questions.count - 1 {
            questionNum += 1
            startTimer()
        } else {
            gameState = .finished
        }
    }
    
    func getCurrentQuestion() -> Question? {
        guard questionNum < questions.count, questionNum < totalQuestions else { return nil }
        return questions[questionNum]
    }
    
    func resetGame() {
        questionNum = 0
        score = 0
        timerValue = 30
        remainingTime = 30
        selectedOption = nil
        isCorrect = nil
        gameState = .playing
        shouldShowCorrectAnswer = false
        shouldNavigateToSchedule = false
        let fetchRequest = NSFetchRequest<NSFetchRequestResult>(entityName: "GameProgress")
        do {
            let results = try context.fetch(fetchRequest) as? [GameProgress]
            results?.forEach { context.delete($0) }
            try context.save()
        } catch {
            print("Error clearing saved progress: \(error)")
        }
        startTimer()
    }
    
    deinit {
        timer?.invalidate()
    }
}

