//
//  RangedValueSliderView.swift
//  AquariumControl
//
//  Created by Uwe Martin on 18.09.23.
//
// inspired by https://stackoverflow.com/questions/62587261/swiftui-2-handle-range-slider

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

/// A view that represents a slider with a range between two values.
struct RangedValueSliderView: View {
    /// The lower value of the range.
    @Binding var sliderLowVal: Double
    /// The upper value of the range.
    @Binding var sliderHighVal: Double
    /// The minimum value allowed for the slider.
    let sliderMinVal: Double
    /// The maximum value allowed for the slider.
    let sliderMaxVal: Double
    
    /// Initializes a new ranged value slider view.
    /// - Parameters:
    ///   - sliderLowVal: A binding to the lower value of the range.
    ///   - sliderHighVal: A binding to the upper value of the range.
    ///   - sliderMinVal: The minimum value allowed for the slider.
    ///   - sliderMaxVal: The maximum value allowed for the slider.
    public init(sliderLowVal: Binding<Double>, sliderHighVal: Binding<Double>, sliderMinVal: Double, sliderMaxVal: Double) {
        self._sliderLowVal = sliderLowVal
        self._sliderHighVal = sliderHighVal
        self.sliderMaxVal = sliderMaxVal
        self.sliderMinVal = sliderMinVal
    }
    
    /// The body of the view.
    var body: some View {
        GeometryReader { geometry in
            sliderView(sliderSize: geometry.size)
        }
    }
    
    /// Creates the slider view based on the provided size.
    /// - Parameter sliderSize: The size available for the slider.
    /// - Returns: A view representing the slider.
    @ViewBuilder private func sliderView(sliderSize: CGSize) -> some View {
        let sliderViewYCenter = sliderSize.height / 2
        ZStack {
            RoundedRectangle(cornerRadius: 2)
                .fill(Color.primary)
                .frame(height: 4)
            ZStack {
                //let _ = print("sliderLowVal=\(sliderLowVal) sliderHighVal=\(sliderHighVal)")
                //let _ = print("slidersize.width=\(sliderSize.width)")
                let sliderDeltaMaxMinVal = sliderMaxVal - sliderMinVal
                let stepWidthInPixel = CGFloat(sliderSize.width) / CGFloat(sliderDeltaMaxMinVal)
                //let _ = print("sliderDeltaMaxMinVal=\(sliderDeltaMaxMinVal) stepWidthInPixel=\(stepWidthInPixel)")
                
                // Calculate Left Thumb initial position
                let leftThumbLocation: CGFloat = CGFloat((max(sliderMinVal, min(sliderMaxVal, sliderLowVal)) - sliderMinVal) * stepWidthInPixel)
                
                // Calculate right thumb initial position
                let rightThumbLocation: CGFloat = CGFloat((max(sliderMinVal, min(sliderMaxVal, sliderHighVal)) - sliderMinVal) * stepWidthInPixel)
                //let _ = print("leftThumbLocation=\(leftThumbLocation) rightThumbLocation=\(rightThumbLocation)")

                // Path between both handles
                lineBetweenThumbs(from: .init(x: leftThumbLocation, y: sliderViewYCenter), to: .init(x: rightThumbLocation, y: sliderViewYCenter))
                
                // Left Thumb Handle
                let leftThumbPoint = CGPoint(x: leftThumbLocation, y: sliderViewYCenter)
                thumbView(position: leftThumbPoint, value: Double(sliderLowVal), textBelowGraph: true)
                    .highPriorityGesture(DragGesture().onChanged { dragValue in
                        
                        let dragLocation = dragValue.location
                        let xThumbOffset = min(max(0, dragLocation.x), sliderSize.width)
                        
                        let newValue = Double(sliderMinVal + xThumbOffset / stepWidthInPixel)
                        
                        // Stop the range thumbs from colliding each other
                        if newValue < sliderHighVal {
                            sliderLowVal = newValue
                        }
                    })
                
                // Right Thumb Handle
                thumbView(position: CGPoint(x: rightThumbLocation, y: sliderViewYCenter), value: sliderHighVal, textBelowGraph: false)
                    .highPriorityGesture(DragGesture().onChanged { dragValue in
                        let dragLocation = dragValue.location
                        let xThumbOffset = min(max(CGFloat(leftThumbLocation), dragLocation.x), sliderSize.width)
                        
                        let newValue = Double(sliderMinVal + xThumbOffset / stepWidthInPixel) // convert back the value bound
                        
                        // Stop the range thumbs from colliding each other
                        if newValue > sliderLowVal {
                            sliderHighVal = newValue
                        }
                    })
            }
        }
    }
    
    /// Creates a line between the two thumb handles.
    /// - Parameters:
    ///   - from: The starting point of the line.
    ///   - to: The ending point of the line.
    /// - Returns: A view representing the line.
    @ViewBuilder func lineBetweenThumbs(from: CGPoint, to: CGPoint) -> some View {
        Path { path in
            path.move(to: from)
            path.addLine(to: to)
        }.stroke(Color.primary, lineWidth: 4)
    }
    
    /// Creates a thumb handle view.
    /// - Parameters:
    ///   - position: The position of the thumb handle.
    ///   - value: The value associated with the thumb handle.
    ///   - textBelowGraph: A Boolean value indicating whether the value text should be displayed below the graph.
    /// - Returns: A view representing the thumb handle.
    @ViewBuilder func thumbView(position: CGPoint, value: Double, textBelowGraph: Bool) -> some View {
        ZStack {
            Text(String(format: "%.1f", value))
                .font(.body)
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

/// A preview provider for RangedValueSliderView.
struct RangedValueSlider_Previews: PreviewProvider {

    /// The previews for RangedValueSliderView.
    static var previews: some View {
        snapshots.previews.previewLayout(.sizeThatFits)
    }
    
    /// The snapshots for RangedValueSliderView.
    static var snapshots: PreviewSnapshots<RangedValueSliderPreviewState> {
        PreviewSnapshots(
            configurations: [
                .init(name: "RangedValueSliderView - standard", state: RangedValueSliderPreviewState()),
            ],
            configure: { state in
                RangedValueSliderView(
                    sliderLowVal: .constant(state.sliderLowVal),
                    sliderHighVal: .constant(state.sliderHighVal),
                    sliderMinVal: 0,
                    sliderMaxVal: 1
                )
            }
        )
    }
    
    /// A structure representing the state for RangedValueSliderView preview.
    struct RangedValueSliderPreviewState {
        /// The lower value for the slider in preview.
        var sliderLowVal = Double(0.1)
        /// The upper value for the slider in preview.
        var sliderHighVal = Double(0.9)
    }
}
#endif
