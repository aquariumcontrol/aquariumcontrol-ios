//
//  MainWatchView.swift
//  AquariumControl Monitor Watch App
//
//  Created by Uwe Martin on 24.09.25.
//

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

@main
struct AquariumControlMonitorWatchApp: App {
    var body: some Scene {
        WindowGroup {
            MainWatchView()
        }
    }
}

/// The main content view for the Apple Watch app.
struct MainWatchView: View {
    // The WatchConnectivityManager is an ObservableObject, so we use @StateObject
    // to keep it alive for the lifetime of this view.
    @StateObject private var connectivityManager = WatchConnectivityManager.shared
    
    // The timer to trigger updates.
    @State private var timer: Timer?
    
    var body: some View {
        ZStack {
            // Main content of the app, vertically centered.
            VStack {
                Text("Aquarium Monitor")
                    .font(.headline)
                    .padding(.bottom, 2)
                
                if let temperature = connectivityManager.temperature {
                    // If a temperature value is available, display it formatted.
                    Text("\(String(format: "%.1f", temperature)) °C")
                        .font(.system(size: 36, weight: .bold))
                        .foregroundStyle(.orange)
                        .padding()
                } else {
                    // Display the status message (e.g., "Loading...", "Error", etc.)
                    Text(connectivityManager.statusMessage)
                        .font(.body)
                        .multilineTextAlignment(.center)
                        .padding()
                }
                Spacer()
                TankLevelPositionView(status: connectivityManager.tank_level_switch)
                Spacer()
                HStack {
                    Spacer()
                    ActuatorStatusView(imageName: "thermometer.medium", status: connectivityManager.heating)
                    Spacer()
                    ActuatorStatusView(imageName: "fanblades", status: connectivityManager.ventilation)
                    Spacer()
                }
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity) // Ensures the content is centered.
        }
        // When the view appears, start the timer.
        .onAppear {
            self.startTimer()
            connectivityManager.requestTemperatureUpdate() // Initial fetch
        }
        // When the view disappears, stop the timer.
        .onDisappear {
            self.stopTimer()
        }
    }
    
    // MARK: - Timer Management
    
    private func startTimer() {
        // Invalidate any existing timer to prevent duplicates.
        self.stopTimer()
        
        // Schedule a new timer to fire every 10 seconds.
        timer = Timer.scheduledTimer(withTimeInterval: 10.0, repeats: true) { _ in
            // Request a temperature update from the iPhone.
            self.connectivityManager.requestTemperatureUpdate()
        }
    }
    
    private func stopTimer() {
        // Invalidate the timer to stop it from firing.
        timer?.invalidate()
        timer = nil
    }
}

#Preview("iPhone not reachable") {
    let mockManager = WatchConnectivityManager.shared
    mockManager.temperature = nil
    mockManager.statusMessage = "iPhone not reachable"
    return MainWatchView()
}

#Preview("Data available") {
    let mockManager = WatchConnectivityManager.shared
    mockManager.temperature = 25.5
    mockManager.refill = true
    mockManager.heating = false
    mockManager.ventilation = true
    mockManager.tank_level_switch = true
    mockManager.statusMessage = "Loaded from preview"
    return MainWatchView()
}
