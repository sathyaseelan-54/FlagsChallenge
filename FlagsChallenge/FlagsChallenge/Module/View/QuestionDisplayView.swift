//
//  QuestionDisplayView.swift
//  FlagsChallenge
//
//  Created by Sathya on 11/09/25.
//

import SwiftUI

struct QuestionDisplayView: View {
    @Environment(\.managedObjectContext) private var viewContext
    @StateObject private var viewModel: GameViewModel
    
    init() {
        _viewModel = StateObject(
            wrappedValue: GameViewModel(context: PersistenceController.shared.container.viewContext)
        )
    }
    
    var body: some View {
        VStack {
            AppSettings.Colors.appprimaryColor
                .frame(maxWidth: .infinity)
                .frame(height: 100)
                .edgesIgnoringSafeArea(.top)
            
            VStack(spacing: 16) {
                VStack {
                    GameHeaderView(timerValue: viewModel.timerValue,
                                   gameState: viewModel.gameState)
                    
                    Divider()
                    
                    if viewModel.gameState != .finished {
                        QuestionCounterView(questionNum: viewModel.questionNum)
                        
                        if let question = viewModel.getCurrentQuestion() {
                            HStack {
                                Image(viewModel.getFlagImage())
                                    .resizable()
                                    .scaledToFit()
                                    .frame(height: 57)
                                    .padding(.horizontal, 10)
                                
                                Spacer()
                                OptionsGridView(
                                    question: question,
                                    selectedOption: viewModel.selectedOption,
                                    gameState: viewModel.gameState,
                                    selectOption: viewModel.selectOption
                                )
                                .padding(.horizontal)
                            }
                        }
                    } else {
                        GameOverView(score: viewModel.score,
                                     restartAction: viewModel.resetGame)
                    }
                }
                .padding()
                .frame(maxWidth: .infinity)
                .background(Color.gray.opacity(0.1))
                .cornerRadius(16)
                .padding(.horizontal)
                
                Spacer()
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity)
        }
        .background(AppSettings.Colors.bgColor)
    }
}

#Preview {
    QuestionDisplayView()
}

struct GameHeaderView: View {
    let timerValue: Int
    let gameState: GameState
    
    var body: some View {
        HStack {
            if gameState != .finished {
                Text("00:\(String(format: "%02d", timerValue))")
                    .padding()
                    .font(AppSettings.Fonts.subTitle(18))
                    .foregroundColor(AppSettings.Colors.titleColor)
                    .background(
                        RoundedRectangle(cornerRadius: 10)
                            .fill(
                                LinearGradient(colors: [.black, .gray.opacity(0.1), .black],
                                               startPoint: .leading,
                                               endPoint: .trailing)
                            )
                            .shadow(radius: 3)
                    )
            }
            
            Spacer()
            
            Text(Constant.flagsChallenge)
                .foregroundStyle(AppSettings.Colors.appprimaryColor)
                .font(AppSettings.Fonts.heading(20))
            
            Spacer()
        }
    }
}

#Preview {
    GameHeaderView(timerValue: .zero, gameState: GameState.playing)
}

struct QuestionCounterView: View {
    let questionNum: Int
    
    var body: some View {
        HStack {
            ZStack {
                RoundedRectangle(cornerRadius: 12)
                    .fill(Color.black)
                    .frame(width: 43, height: 34)
                
                Circle()
                    .fill(Color.orange)
                    .frame(width: 29, height: 29)
                    .overlay(
                        Text(" \(questionNum + 1) ")
                            .background(Color.orange)
                            .foregroundStyle(AppSettings.Colors.titleColor)
                            .font(AppSettings.Fonts.title(15))
                    )
            }
            
            Spacer()
            
            Text(Constant.question)
                .foregroundStyle(AppSettings.Colors.titleColor)
                .font(AppSettings.Fonts.title(12))
            
            Spacer()
        }
    }
}



private struct OptionsGridView: View {
    let question: Question
    let selectedOption: Int?
    let gameState: GameState
    let selectOption: (Int) -> Void
    
    var body: some View {
        VStack(spacing: 12) {
            ForEach(0..<2, id: \.self) { row in
                HStack(spacing: 18) {
                    ForEach(0..<2, id: \.self) { col in
                        let index = row * 2 + col
                        let country = question.countries[index]
                        
                        CustomOptionButton(
                            title: country.country_name,
                            id: country.id,
                            isSelected: selectedOption == country.id,
                            isCorrect: country.id == question.answer_id,
                            showResult: gameState == .showingResult,
                            action: { selectOption(country.id) }
                        )
                    }
                }
            }
        }
    }
}


struct GameOverView: View {
    let score: Int
    let restartAction: () -> Void
    
    var body: some View {
        VStack(spacing: 10) {
            Text(Constant.gameOver)
                .font(AppSettings.Fonts.heading(30))
                .foregroundStyle(.orange)
            
            Text("SCORE: \(score)/15")
                .font(AppSettings.Fonts.subTitle(25))
                .foregroundStyle(AppSettings.Colors.titleColor)
            
            Button(Constant.restart) {
                restartAction()
            }
            .padding()
            .background(AppSettings.Colors.appprimaryColor)
            .cornerRadius(12)
            .foregroundStyle(AppSettings.Colors.titleColor)
            .frame(maxWidth: .infinity)
            .frame(height: 50)
            .clipShape(RoundedRectangle(cornerRadius: 12))
        }
    }
}
