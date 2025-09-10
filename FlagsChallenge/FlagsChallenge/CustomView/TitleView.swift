//
//  TitleView.swift
//  FlagsChallenge
//
//  Created by Sathya on 11/09/25.
//

import SwiftUI

struct TitleView: View {
    let title: String
    let subtitle: String
    
    var body: some View {
        VStack(alignment: .center, spacing: 10) {
            Text(title)
                .font(AppSettings.Fonts.heading(60))
                .foregroundColor(AppSettings.Colors.titleColor)

            Text(subtitle)
                .font(AppSettings.Fonts.heading(50))
                .foregroundColor(AppSettings.Colors.titleColor)
        }
        .frame(maxWidth: .infinity, alignment: .center)
        .padding(.horizontal)
        .padding(.top, 20)
    }
}

#Preview {
    TitleView(title: "Flag", subtitle: "Challenge")
}


struct CenterImageView: View {
    let imageName: String
    
    var body: some View {
        Image(imageName)
            .resizable()
            .scaledToFit()
            .frame(width: 280, height: 280)
            .padding(.top, 50)
    }
}

#Preview {
    CenterImageView(imageName: "Logo")
}


struct GradientButton: View {
    let text: String
    let action: () -> Void
    
    var body: some View {
        Button(action: action) {
            Text(text)
                .foregroundColor(.white)
                .font(AppSettings.Fonts.heading(20))
                .padding()
                .frame(width: 200)
                .background(
                    LinearGradient(colors: [.orange,.red], startPoint: .topLeading, endPoint: .bottomTrailing)
                )
                .cornerRadius(16)
                .shadow(radius: 6)
        }
    }
}

#Preview {
    GradientButton(text: "Let's Start", action: {})
}
