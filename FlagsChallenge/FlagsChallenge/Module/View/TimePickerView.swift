//
//  TimePickerView.swift
//  FlagsChallenge
//
//  Created by Sathya on 11/09/25.
//

import SwiftUI

struct WheelPicker: View {
    let title: String
    let range: Range<Int>
    @Binding var selection: Int
    
    var body: some View {
        VStack(spacing: 5) {
            Text(title)
                .font(AppSettings.Fonts.title(17))
            
            Picker("", selection: $selection) {
                ForEach(range, id: \.self) { value in
                    Text("\(value)").tag(value)
                }
            }
            .pickerStyle(WheelPickerStyle())
            .frame(width: 80, height: 90)
        }
    }
}

struct TimePickerView: View {
    @Binding var hour: Int
    @Binding var minute: Int
    @Binding var second: Int
    
    var body: some View {
        HStack(spacing: 16) {
            WheelPicker(title: Constant.hour, range: 0..<13, selection: $hour)
            WheelPicker(title: Constant.minute, range: 0..<61, selection: $minute)
            WheelPicker(title: Constant.second, range: 0..<61, selection: $second)
        }
        .padding(.vertical, 4)
    }
}

#Preview {
    TimePickerView(hour: .constant(1), minute: .constant(2), second: .constant(0))
}
