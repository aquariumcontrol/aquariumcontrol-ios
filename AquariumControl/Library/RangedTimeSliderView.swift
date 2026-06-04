//
//  RangedTimeSliderView.swift
//  AquariumControl
//
//  Created by Uwe Martin on 23.09.23.
//
// inspired by https://stackoverflow.com/questions/62587261/swiftui-2-handle-range-slider
// and
// https://stackoverflow.com/questions/50950092/calculating-the-difference-between-two-dates-in-swift

/*
 * Copyright 2025 Uwe Martin
 *
 * Permission is hereby granted, free of charge, to any person obtaining a copy
 * of this software and associated documentation files (the "Software"), to deal
 * in the Software without restriction, including without limitation the rights
 * to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
 * copies of the Software, and to permit persons to whom the Software is
 * furnished to do so, subject to the following conditions:
 *
 * The above copyright notice and this permission notice shall be included in all
 * copies or substantial portions of the Software.
 *
 * THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
 * IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
 * FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
 * AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
 * LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
 * OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
 * SOFTWARE.
 */

import SwiftUI

extension Date {
    /// Calculates the time interval between two dates.
    /// - Parameters:
    ///   - lhs: The first date.
    ///   - rhs: The second date.
    /// - Returns: The time interval between the two dates.
    static func - (lhs: Date, rhs: Date) -> TimeInterval {
        return lhs.timeIntervalSinceReferenceDate - rhs.timeIntervalSinceReferenceDate
    }
}

/// A view that provides a slider with two handles to select a time range within a day.
struct RangedTimeSliderView: View {
    /// The start time selected by the slider.
    @Binding var sliderStartTime: Date
    
    /// The stop time selected by the slider.
    @Binding var sliderStopTime: Date
    
    /// The internal representation of the start time in seconds from the reference date.
    @State var sliderLowVal: Int
    
    /// The internal representation of the stop time in seconds from the reference date.
    @State var sliderHighVal: Int
    
    /// The number of seconds in a day minus one.
    private let secondsPerDay = 24 * 3600 - 1
    
    /// The reference date used for time calculations (start of the day).
    private var referenceDate: Date
    
    /// The date formatter for displaying time.
    private let dateFormatter = DateFormatter()
    
    /// Initializes a new instance of `RangedTimeSliderView`.
    /// - Parameters:
    ///   - sliderStartTime: A binding to the start time.
    ///   - sliderStopTime: A binding to the stop time.
    public init(sliderStartTime: Binding<Date>, sliderStopTime: Binding<Date>) {
        self._sliderStartTime = sliderStartTime
        self._sliderStopTime = sliderStopTime
        
        // 1. Force UTC Calendar for calculations
        var utcCalendar = Calendar.current
        utcCalendar.timeZone = TimeZone(abbreviation: "UTC")!
        
        // 2. Create the reference date in UTC
        referenceDate = utcCalendar.date(bySettingHour: 0, minute: 0, second: 0, of: sliderStartTime.wrappedValue)!

        let timeIntervalStartTime = sliderStartTime.wrappedValue - referenceDate
        let timeIntervalStopTime = sliderStopTime.wrappedValue - referenceDate
               
        _sliderLowVal = State(initialValue: Int(timeIntervalStartTime.rounded()))
        _sliderHighVal = State(initialValue: Int(timeIntervalStopTime.rounded()))
        
        // 3. Force the Display Formatter to UTC
        dateFormatter.dateFormat = "HH:mm:ss"
        dateFormatter.timeZone = TimeZone(abbreviation: "UTC")
    }
    
    /// The content and behavior of the view.
    var body: some View {
        GeometryReader { geometry in
            sliderView(sliderSize: geometry.size)
        }
    }
    
    /// Creates the slider view based on the available size.
    /// - Parameter sliderSize: The size available for the slider.
    /// - Returns: A view representing the slider.
    @ViewBuilder private func sliderView(sliderSize: CGSize) -> some View {
        let sliderMaxVal = secondsPerDay
        let sliderMinVal = 0
        let sliderViewYCenter = sliderSize.height / 2
        ZStack {
            RoundedRectangle(cornerRadius: 2)
                .fill(Color.primary)
                .frame(height: 4)
            ZStack {
                //let _ = print("sliderLowVal=\(sliderLowVal) sliderHighVal=\(sliderHighVal)")
                //let _ = print("slidersize.width=\(sliderSize.width)")
                let sliderDeltaMaxMinVal = secondsPerDay
                let stepWidthInPixel = CGFloat(sliderSize.width) / CGFloat(sliderDeltaMaxMinVal)
                //let _ = print("sliderDeltaMaxMinVal=\(sliderDeltaMaxMinVal) stepWidthInPixel=\(stepWidthInPixel)")
                
                // Calculate Left Thumb initial position
                let leftThumbLocation: CGFloat = CGFloat(max(sliderMinVal, min(sliderMaxVal, sliderLowVal)) - sliderMinVal) * stepWidthInPixel
                
                // Calculate right thumb initial position
                let rightThumbLocation: CGFloat = CGFloat(max(sliderMinVal, min(sliderMaxVal, sliderHighVal)) - sliderMinVal) * stepWidthInPixel
                //let _ = print("leftThumbLocation=\(leftThumbLocation) rightThumbLocation=\(rightThumbLocation)")

                // Path between both handles
                lineBetweenThumbs(from: .init(x: leftThumbLocation, y: sliderViewYCenter), to: .init(x: rightThumbLocation, y: sliderViewYCenter))
                
                // Left Thumb Handle
                let leftThumbPoint = CGPoint(x: leftThumbLocation, y: sliderViewYCenter)
                thumbView(position: leftThumbPoint, time: sliderStartTime, textBelowGraph: true, textOffsetToRight: true)
                    .highPriorityGesture(DragGesture().onChanged { dragValue in
                        
                        let dragLocation = dragValue.location
                        let xThumbOffset = min(max(0, dragLocation.x), sliderSize.width)
                        
                        let newValue = Double(CGFloat(sliderMinVal) + xThumbOffset / stepWidthInPixel)
                        
                        // Stop the range thumbs from colliding each other
                        if newValue < Double(sliderHighVal) {
                            sliderLowVal = Int(newValue)
                        }

                        let timeIntervalNewStartTime = TimeInterval(sliderLowVal)
                        sliderStartTime = referenceDate + timeIntervalNewStartTime
                    })
                
                // Right Thumb Handle
                thumbView(position: CGPoint(x: rightThumbLocation, y: sliderViewYCenter), time: sliderStopTime, textBelowGraph: false, textOffsetToRight: false)
                    .highPriorityGesture(DragGesture().onChanged { dragValue in
                        let dragLocation = dragValue.location
                        let xThumbOffset = min(max(CGFloat(leftThumbLocation), dragLocation.x), sliderSize.width)
                        
                        let newValue = Double(CGFloat(sliderMinVal) + xThumbOffset / stepWidthInPixel) // convert back the value bound
                        
                        // Stop the range thumbs from colliding each other
                        if newValue > Double(sliderLowVal) {
                            sliderHighVal = Int(newValue)
                        }
                        
                        let timeIntervalNewStopTime = TimeInterval(sliderHighVal)
                        sliderStopTime = referenceDate + timeIntervalNewStopTime
                    })
            }
        }
    }
    
    /// Draws a line between the two thumbs.
    /// - Parameters:
    ///   - from: The starting point.
    ///   - to: The ending point.
    /// - Returns: A view representing the line.
    @ViewBuilder func lineBetweenThumbs(from: CGPoint, to: CGPoint) -> some View {
        Path { path in
            path.move(to: from)
            path.addLine(to: to)
        }.stroke(Color.primary, lineWidth: 4)
    }
    
    /// Creates a thumb view.
    /// - Parameters:
    ///   - position: The position of the thumb.
    ///   - time: The time associated with the thumb.
    ///   - textBelowGraph: A Boolean value indicating if the time text should be below the thumb.
    ///   - textOffsetToRight: A Boolean value indicating if the time text should be offset to the right.
    /// - Returns: A view representing the thumb and its label.
    @ViewBuilder func thumbView(position: CGPoint, time: Date, textBelowGraph: Bool, textOffsetToRight: Bool) -> some View {
        ZStack {
            let timeString = dateFormatter.string(from: time)
            Text(timeString)
                .font(.body)
                .offset(x: textOffsetToRight ? 50 : -50)
                .offset(y: textBelowGraph ? -20 : 20)
            Circle()
                .frame(width: 24, height: 24)
                .foregroundColor(.primary)
                .shadow(color: Color.black.opacity(0.16), radius: 8, x: 0, y: 2)
                .contentShape(Rectangle())
        }
        .position(x: position.x, y: position.y)
    }
}

#if arch(arm64) && DEBUG && canImport(PreviewSnapshots)
import PreviewSnapshots

/// Previews for `RangedTimeSliderView`.
struct RangedTimeSlider_Previews: PreviewProvider {

    /// The previews to be displayed.
    static var previews: some View {
        snapshots.previews.previewLayout(.sizeThatFits)
    }
    
    /// The snapshots for previewing.
    static var snapshots: PreviewSnapshots<RangedTimeSliderPreviewState> {
        PreviewSnapshots(
            configurations: [
                .init(name: "RangedTimeSliderView - standard", state: RangedTimeSliderPreviewState()),
            ],
            configure: { state in
                RangedTimeSliderView(
                    sliderStartTime: .constant(state.sliderStartTime),
                    sliderStopTime: .constant(state.sliderStopTime)
                )
            }
        )
    }
    
    /// The state used for previews.
    struct RangedTimeSliderPreviewState {
        /// The start time for the preview.
        var sliderStartTime = Date(timeIntervalSinceReferenceDate: 3600)
        
        /// The stop time for the preview.
        var sliderStopTime = Date(timeIntervalSinceReferenceDate: 3600*22)
    }
}
#endif
