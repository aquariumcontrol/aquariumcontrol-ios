//
//  AquariumControl_WatchMonitorApp.swift
//  AquariumControl WatchMonitor Watch App
//
//  Created by Uwe Martin on 24.09.25.
//

import SwiftUI

@main
struct AquariumControlMonitorWatchApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
    }
}

/// The main content view for the Apple Watch app.
struct ContentView: View {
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
                HStack {
                    Image(systemName: "sink")
                    if let refill = connectivityManager.refill {
                        if refill {
                            Text("ON")
                        }
                        else {
                            Text("OFF")
                        }
                    }
                    else {
                        Text("N/A")
                    }
                    Spacer()
                    Image(systemName: "thermometer.medium")
                    if let heating = connectivityManager.heating {
                        if heating {
                            Text("ON")
                        }
                        else {
                            Text("OFF")
                        }
                    }
                    else {
                        Text("N/A")
                    }
                    Spacer()
                    Image(systemName: "fanblades")
                    if let ventilation = connectivityManager.ventilation {
                        if ventilation {
                            Text("ON")
                        }
                        else {
                            Text("OFF")
                        }
                    }
                    else {
                        Text("N/A")
                    }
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
    return ContentView()
}

#Preview("Temperature available") {
    let mockManager = WatchConnectivityManager.shared
    mockManager.temperature = 25.5
    mockManager.refill = true
    mockManager.heating = false
    mockManager.ventilation = true
    mockManager.statusMessage = "Loaded from preview"
    return ContentView()
}
