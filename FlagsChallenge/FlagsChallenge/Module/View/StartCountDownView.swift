//
//  StartCountDownView.swift
//  FlagsChallenge
//
//  Created by Sathya on 11/09/25.
//

import SwiftUI

struct StartCountDownView: View {
    @State private var timeRemaining = 20
    @State private var isActive = true
    @State private var showChallenge = false
   
    
    let timer = Timer.publish(every: 1, on: .main, in: .common).autoconnect()
    
    var body: some View {
        NavigationStack {
            VStack(spacing: 0) {
                AppSettings.Colors.appprimaryColor
                    .frame(height: 100)
                    .frame(maxWidth: .infinity)
                    .ignoresSafeArea(edges: .top)

                VStack {
                    VStack(spacing: 16) {
                        HStack {
                            Text(Constant.timeTen)
                                .padding(8)
                                .font(.system(size: 18, weight: .semibold))
                                .foregroundColor(AppSettings.Colors.titleColor)
                                .background(
                                    RoundedRectangle(cornerRadius: 10)
                                        .fill(
                                            LinearGradient(colors: [.black, .gray.opacity(0.1), .black],startPoint: .leading,endPoint: .trailing)
                                        )
                                        .shadow(radius: 3)
                                )
                               

                            Spacer()

                            Text(Constant.flagsChallenge)
                                .foregroundStyle(.orange)
                                .shadow(color: .black, radius: 0.5, x: 1, y: 0.5)
                                .font(.system(size: 20, weight: .bold))

                            Spacer()
                        }
                        
                        Divider()

                        VStack(spacing: 8) {

                            Text(Constant.willStartIn)
                                .font(.system(size: 24, weight: .bold))
                                .foregroundStyle(.primary)
                            
                            Text(String(format: "00:%02d", timeRemaining))
                                .font(.system(size: 34,weight: .bold))
                                .foregroundStyle(.gray)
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
                .navigationDestination(isPresented: $showChallenge) {
                    QuestionDisplayView()
                        .navigationBarBackButtonHidden(false)
                }
            }
            .background(AppSettings.Colors.bgColor)
            .onReceive(timer) { _ in
                guard isActive else { return }
                if timeRemaining > 0 {
                    timeRemaining -= 1
                } else {
                    isActive = false
                    showChallenge = true
                }
            }
        }
        
    }
}


#Preview {
    StartCountDownView()
}
