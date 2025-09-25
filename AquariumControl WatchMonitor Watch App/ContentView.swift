//
//  AquariumControl_WatchMonitorApp.swift
//  AquariumControl WatchMonitor Watch App
//
//  Created by Uwe Martin on 24.09.25.
//

import SwiftUI

@main
struct AquariumControl_WatchMonitor_Watch_App: App {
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

    var body: some View {
        ZStack {
            // Main content of the app, vertically centered.
            VStack {
                Text("Aquarium Temperature")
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
                Button(action: {
                    // Call the method to request a temperature update from the iPhone.
                    connectivityManager.requestTemperatureUpdate()
                }) {
                    Image(systemName: "arrow.counterclockwise.circle.fill")
                        .resizable()
                        .scaledToFit()
                        .frame(width: 44, height: 44)
                        .foregroundStyle(.teal, .white)
                        .shadow(radius: 5)
                        .padding(.bottom, 2)
                }
                .buttonStyle(.plain) // Use plain style to prevent the button from being colored.
            }
            .frame(maxWidth: .infinity, maxHeight: .infinity) // Ensures the content is centered.
        }
        // When the view appears for the first time, request an initial update.
        .onAppear {
            connectivityManager.requestTemperatureUpdate()
        }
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
    mockManager.statusMessage = "Loaded from preview"
    return ContentView()
}
