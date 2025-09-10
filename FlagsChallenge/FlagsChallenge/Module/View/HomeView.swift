//
//  HomeView.swift
//  FlagsChallenge
//
//  Created by Sathya on 11/09/25.
//

import SwiftUI

struct HomeView: View {
    @State private var goToSchedule = false
    
    var body: some View {
        NavigationStack {
            ZStack {
                LinearGradient(colors: [.orange.opacity(0.9), AppSettings.Colors.bgColor.opacity(0.1)],
                               startPoint: .top,
                               endPoint: .bottomTrailing)
                    .ignoresSafeArea()

                VStack(spacing: 30) {
                    
                    TitleView(title: Constant.flags, subtitle: Constant.challengs)
                    CenterImageView(imageName: "Logo")
                    
                    GradientButton(text: Constant.letsBegin) {
                        goToSchedule = true
                    }
                    .padding(.bottom, 50)
                    
                    .navigationDestination(isPresented: $goToSchedule) {
                        ScheduleGameView()
                            .navigationBarBackButtonHidden(true)
                    }
                    
                    Spacer()
                }
            }
        }
    }
}

#Preview {
    HomeView()
}

