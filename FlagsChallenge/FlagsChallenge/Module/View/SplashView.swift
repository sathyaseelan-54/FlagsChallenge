//
//  SplashView.swift
//  FlagsChallenge
//
//  Created by Sathya on 11/09/25.
//

import SwiftUI

struct SplashView: View {
    @State private var isActive = false
    @State private var scale: CGFloat = 0.6
    var body: some View {
        if isActive {
            HomeView()
        } else {
            ZStack{
                LinearGradient(colors: [.orange.opacity(0.9), .white.opacity(0.1)],
                               startPoint: .top,
                               endPoint: .bottomTrailing)
                .ignoresSafeArea()
                
                VStack {
                    Image("appstore")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 120, height: 120)
                        
                        .scaleEffect(scale)
                        .onAppear {
                            withAnimation(.easeIn(duration: 1.0)) {
                                scale = 1.2
                            }
                        }
                    
                    Text("Flag Challenge")
                        .font(.system(size: 32, weight: .bold))
                        .foregroundColor(AppSettings.Colors.titleColor)
                }
                
            }
            .onAppear {
                DispatchQueue.main.asyncAfter(deadline: .now() + 2.0) {
                    withAnimation {
                        isActive = true
                    }
                }
            }
        }
            
    }
}

#Preview {
    SplashView()
}
