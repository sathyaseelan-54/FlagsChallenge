//
//  ScheduleGameView.swift
//  FlagsChallenge
//
//  Created by Sathya on 11/09/25.
//

import SwiftUI

struct ScheduleGameView: View {
    @ObservedObject var viewModel = ScheduleViewModel()
    @State private var hour = 0
    @State private var minute = 0
    @State private var second = 0
    @State private var navigStartCountDownView = false
    
    var body: some View {
        NavigationStack {
            VStack {
                AppSettings.Colors.appprimaryColor
                    .frame(maxWidth: .infinity)
                    .frame(height: 100)
                    .edgesIgnoringSafeArea(.top)
                
                VStack(spacing: 16) {
                    VStack {
                        HStack {
                            Text(Constant.timeTen)
                                .padding()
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
                                .font(.system(size: 18, weight: .semibold))
                                .foregroundColor(.orange)
                                .shadow(color: .black, radius: 0.9, x: 0.5, y: 0.7)
                            
                            Spacer()
                        }
                        .padding(.horizontal,0)
                        
                        Divider()
                        
                        HStack {
                            Text(Constant.challengs)
                                .font(.title2)
                                .fontWeight(.regular)
                            Text(Constant.scheducle)
                                .font(.title2)
                                .fontWeight(.black)
                        }
                        
                        
                        TimePickerView(hour: $hour, minute: $minute, second: $second)
                            .padding(.horizontal)
                        
                        Button(action: {
                            let now = Date()
                            let duration = TimeInterval(hour * 3600 + minute * 60 + second)
                            let scheduled = now.addingTimeInterval(duration)
                            viewModel.saveSelectedDate(scheduled)
                           
                            DispatchQueue.main.asyncAfter(deadline: .now() + duration) {
                                navigStartCountDownView = true
                            }
                        }) {
                            Text(Constant.save)
                                .font(.headline)
                                .foregroundColor(.white)
                                .padding()
                                .frame(width: 140)
                                .background(AppSettings.Colors.appprimaryColor)
                                .cornerRadius(7)
                        }
                        
                        .navigationDestination(isPresented: $navigStartCountDownView) {
                            StartCountDownView()
                                .navigationBarBackButtonHidden(false)
                        }
                        
                        Spacer()
                    }
                    .frame(height: 300)
                    
                    .padding()
                    .background(Color.gray.opacity(0.1))
                    .cornerRadius(12)
                    .padding(.horizontal,12)
                    
                    
                    Spacer()
                }
                .frame(maxWidth: .infinity, maxHeight: .infinity)
               
            }
            .background(AppSettings.Colors.bgColor)
        }
    }
}

#Preview {
    ScheduleGameView()
}
