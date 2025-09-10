//
//  CustomOptionButton.swift
//  FlagsChallenge
//
//  Created by Sathya on 11/09/25.
//

import SwiftUI

struct CustomOptionButton: View {
    let title: String
    let id: Int
    let isSelected: Bool
    let isCorrect: Bool
    let showResult: Bool
    let action: () -> Void
    
    var body: some View {
        VStack(spacing: 4) {
            Button(action: {
                action()
            }) {
                Text(title)
                    .font(AppSettings.Fonts.subTitle(16))
                    .foregroundColor(AppSettings.Colors.titleColor)
                    .frame(maxWidth: .infinity, alignment: .center)
                    
                    .padding()
                    .background(backgroundShape)
            }
            .disabled(showResult)
            
            if showResult {
                if isSelected {
                    if isCorrect {
                        Text("CORRECT")
                            .foregroundColor(.green)
                            .font(.caption)
                            .bold()
                    } else {
                        Text("WRONG")
                            .foregroundColor(.red)
                            .font(.caption)
                            .bold()
                    }
                } else if isCorrect {
                    Text("CORRECT")
                        .foregroundColor(.green)
                        .font(.caption)
                        .bold()
                }
            }
        }
        .frame(height: 60)
    }
    
    private var backgroundShape: some View {
        RoundedRectangle(cornerRadius: 8)
            .strokeBorder(borderColor, lineWidth: 2)
            .background(RoundedRectangle(cornerRadius: 8).fill(fillColor))
    }
    
    private var borderColor: Color {
        if showResult && isCorrect { return .green }
        return .black.opacity(0.6)
    }
    
    private var fillColor: Color {
        if showResult {
            if isSelected && !isCorrect {
                return .red.opacity(0.8)
            } else if isCorrect {
                return .green.opacity(0.8)
            }
        }
        return .clear
    }
    
    private var textColor: Color {
        if showResult {
            if isSelected && !isCorrect { return AppSettings.Colors.titleColor }
            if isCorrect { return AppSettings.Colors.titleColor }
        }
        return .black
    }
}

#Preview {
    CustomOptionButton(title: "Start", id: 1, isSelected: false, isCorrect: true, showResult: false, action: {})
}
