//
//  ScheduleItemView.swift
//  AquariumControl
//
//  Created by Uwe Martin on 17.12.25.
//

import SwiftUI

// Helper View to reduce duplication
struct ScheduleItemView: View {
    let title: String
    @Binding var data: ScheduleData
    
    var body: some View {
        VStack {
            Text(title).font(.headline)
            RangedTimeSliderView(sliderStartTime: $data.startTime, sliderStopTime: $data.stopTime)
            Toggle("Activate limitation", isOn: $data.isActive)
        }
        .padding()
        .background(Color(UIColor.secondarySystemBackground))
        .cornerRadius(10)
    }
}
