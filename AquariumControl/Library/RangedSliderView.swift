//
//  File.swift
//  AquariumControl
//
//  Created by Uwe Martin on 18.09.23.
//
// inspired by https://stackoverflow.com/questions/62587261/swiftui-2-handle-range-slider

import SwiftUI

struct RangedSliderView: View {
    @Binding var sliderLowPos: Double
    @Binding var sliderHighPos: Double
    let sliderBounds: ClosedRange<Int>
    
    public init(sliderLowPos: Binding<Double>, sliderHighPos: Binding<Double>, bounds: ClosedRange<Int>) {
        self._sliderLowPos = sliderLowPos
        self._sliderHighPos = sliderHighPos
        self.sliderBounds = bounds
    }
    
    var body: some View {
        GeometryReader { geometry in
            sliderView(sliderSize: geometry.size)
        }
    }
    
        
    @ViewBuilder private func sliderView(sliderSize: CGSize) -> some View {
        let sliderViewYCenter = sliderSize.height / 2
        ZStack {
            RoundedRectangle(cornerRadius: 2)
                .fill(Color.black)
                .frame(height: 4)
            ZStack {
                let sliderBoundDifference = sliderBounds.count - 1
                let _ = print("sliderBoundDifference=\(sliderBoundDifference)")
                let stepWidthInPixel = CGFloat(sliderSize.width) / CGFloat(sliderBoundDifference)
                // Calculate Left Thumb initial position
                let leftThumbLocation: CGFloat = sliderLowPos == Double(sliderBounds.lowerBound)
                    ? 0
                    : CGFloat(sliderLowPos - Double(sliderBounds.lowerBound)) * stepWidthInPixel
                
                // Calculate right thumb initial position
                let rightThumbLocation = CGFloat(sliderHighPos) * stepWidthInPixel
                
                // Path between both handles
                lineBetweenThumbs(from: .init(x: leftThumbLocation, y: sliderViewYCenter), to: .init(x: rightThumbLocation, y: sliderViewYCenter))
                
                // Left Thumb Handle
                let leftThumbPoint = CGPoint(x: leftThumbLocation, y: sliderViewYCenter)
                thumbView(position: leftThumbPoint, value: Double(sliderLowPos))
                    .highPriorityGesture(DragGesture().onChanged { dragValue in
                        
                        let dragLocation = dragValue.location
                        let xThumbOffset = min(max(0, dragLocation.x), sliderSize.width)
                        
                        let newValue = Double(sliderBounds.lowerBound) + Double(xThumbOffset / stepWidthInPixel)
                        
                        // Stop the range thumbs from colliding each other
                        if newValue < sliderHighPos {
                            sliderLowPos = newValue
                        }
                    })
                
                // Right Thumb Handle
                thumbView(position: CGPoint(x: rightThumbLocation, y: sliderViewYCenter), value: sliderHighPos)
                    .highPriorityGesture(DragGesture().onChanged { dragValue in
                        let dragLocation = dragValue.location
                        let xThumbOffset = min(max(CGFloat(leftThumbLocation), dragLocation.x), sliderSize.width)
                        
                        var newValue = Double(xThumbOffset / stepWidthInPixel) // convert back the value bound
                        newValue = min(newValue, Double(sliderBounds.upperBound))
                        
                        // Stop the range thumbs from colliding each other
                        if newValue > sliderLowPos {
                            sliderHighPos = newValue
                        }
                    })
            }
        }
    }
    
    @ViewBuilder func lineBetweenThumbs(from: CGPoint, to: CGPoint) -> some View {
        Path { path in
            path.move(to: from)
            path.addLine(to: to)
        }.stroke(Color.black, lineWidth: 4)
    }
    
    @ViewBuilder func thumbView(position: CGPoint, value: Double) -> some View {
        ZStack {
            Text(String(format: "%.1f", value))
                .font(.body)
//                .font(.secondaryFont(weight: .semibold, size: 10))
                .offset(y: -20)
            Circle()
                .frame(width: 24, height: 24)
                .foregroundColor(.black)
                .shadow(color: Color.black.opacity(0.16), radius: 8, x: 0, y: 2)
                .contentShape(Rectangle())
        }
        .position(x: position.x, y: position.y)
    }
}
