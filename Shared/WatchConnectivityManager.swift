//
//  WatchConnectivityManager.swift
//  AquariumControl
//
//  Created by Uwe Martin on 25.09.25.
//
import Combine
import Foundation
import WatchConnectivity
import SwiftUI

/// A protocol to define the contract for watch-to-phone and phone-to-watch communication.
protocol WatchConnectivityProtocol: AnyObject {
    func sendMessageToPhone(message: [String: Any])
}

/// A singleton class that manages all Watch Connectivity sessions.
/// It observes WCSession state and handles incoming messages.
final class WatchConnectivityManager: NSObject, WCSessionDelegate, ObservableObject {
    
    // MARK: - Singleton
    
    /// The shared singleton instance.
    static let shared = WatchConnectivityManager()
    
    // MARK: - Published Properties
    
    /// The temperature value received from the iOS app.
    @Published var temperature: Double?
    
    /// The refill actuator state received from the iOS app.
    @Published var refill: Bool?
    
    /// The heating actuator state received from the iOS app.
    @Published var heating: Bool?
    
    /// The ventilation actuator state received from the iOS app.
    @Published var ventilation: Bool?
    
    /// The tank level switch position received from the iOS app.
    @Published var tank_level_switch: Bool?
    
    /// A status message to display, like "Loading..." or "Error".
    @Published var statusMessage: String = "Loading..."
    
    // A set to hold Combine subscriptions to prevent them from being deallocated.
    private var cancellables = Set<AnyCancellable>()
    
    // MARK: - Initializer
    
    private override init() {
        super.init()
        if WCSession.isSupported() {
            let session = WCSession.default
            session.delegate = self
            session.activate()
        } else {
            print("WCSession is not supported on this device.")
            statusMessage = "Device not supported."
        }
    }
    
    // MARK: - WCSessionDelegate
    
    /// Called when the session has been activated.
    func session(_ session: WCSession, activationDidCompleteWith activationState: WCSessionActivationState, error: Error?) {
        DispatchQueue.main.async {
            if activationState == .activated {
                print("WCSession activated.")
                self.statusMessage = "Ready to load data"
            } else {
                print("WCSession activation failed: \(String(describing: error?.localizedDescription))")
                self.statusMessage = "Activation failed."
            }
        }
    }
    
    /// Called when the session is reachable.
    func sessionReachabilityDidChange(_ session: WCSession) {
        if session.isReachable {
            print("Session became reachable.")
            DispatchQueue.main.async {
                self.statusMessage = "Ready to load data"
            }
        } else {
            print("Session became unreachable.")
            DispatchQueue.main.async {
                self.statusMessage = "iPhone not reachable."
            }
        }
    }
    
    // Use of conditional compilation to include specific code for each platform.
    #if os(watchOS)
    /// Called on the watch when a message is received from the paired iOS device.
    func session(_ session: WCSession, didReceiveMessage message: [String : Any], replyHandler: @escaping ([String : Any]) -> Void) {
        print("Received message on watch: \(message)")
        
        replyHandler(["status": "Message received"])
    }
    
    func session(_ session: WCSession, didReceiveApplicationContext applicationContext: [String : Any]) {
        // Handle incoming application context if needed.
    }
    
    // MARK: - Watch-to-iPhone Communication
    
    /// Sends a message to the iPhone to request a temperature update.
    func requestTemperatureUpdate() {
        guard WCSession.default.isReachable else {
            statusMessage = "iPhone not reachable."
            print("iPhone is not reachable.")
            return
        }
        
        print("Requesting temperature update from iPhone.")
        statusMessage = "Loading..."
        
        let message = ["request": "temperatureUpdate"]
        
        WCSession.default.sendMessage(message, replyHandler: { reply in
            // Ensure the UI is updated on the main thread.
            DispatchQueue.main.async {
                if let temp = reply["temperature"] as? Double {
                    self.temperature = temp
                    self.statusMessage = "Temperature updated."
                    print("Updated temperature to \(temp)")
                } else if let errorString = message["error"] as? String {
                    self.statusMessage = errorString
                }
            }
            print("Received reply from iPhone: \(reply)")
        }, errorHandler: { error in
            DispatchQueue.main.async {
                self.statusMessage = "Error: \(error.localizedDescription)"
            }
            print("Error sending message: \(error.localizedDescription)")
        })
    }
    #elseif os(iOS)
    
    weak var summaryGetData: SummaryGetData?
    
    /// Called on the iOS app when a message is received from the paired Apple Watch.
    func session(_ session: WCSession, didReceiveMessage message: [String : Any], replyHandler: @escaping ([String : Any]) -> Void) {
        print("Received message on iOS: \(message)")
        
        if let request = message["request"] as? String, request == "temperatureUpdate" {
            // Use Task to run the data-fetching and reply logic on the MainActor.
            Task { @MainActor in
                guard let summaryGetData = summaryGetData else {
                    let errorMessage: [String: Any] = ["error": "Data provider not set."]
                    replyHandler(errorMessage)
                    return
                }
                
                // Listen for a one-time update from the data provider using Combine.
                // Store the cancellable in a set to keep the subscription active.
                summaryGetData.$tableData
                    .sink { data in
                        // The .tempWater property is a non-optional String, so we don't need if let on it.
                        if let temperature = Double(data.tempWater) {
                            let replyMessage: [String: Any] = ["temperature": temperature]
                            replyHandler(replyMessage)
                        } else {
                            let errorMessage: [String: Any] = ["error": "Temperature not available."]
                            replyHandler(errorMessage)
                        }
                    }
                    .store(in: &cancellables) // Store the subscription to prevent immediate deallocation
                
                
                // Trigger the data fetch on the SummaryGetData class.
                summaryGetData.fetchData()
            }
        }
    }
    
    /// Set the temperature value so that WatchApp can retrieve it.
    func setTemperature(temperature: Double) {
        self.temperature = temperature
    }
    
    /// Set the refill actuator state value so that WatchApp can retrieve it.
    func setRefillActuatorState(refill: Bool) {
        self.refill = refill
    }

    /// Set the heating actuator state value so that WatchApp can retrieve it.
    func setHeatingActuatorState(heating: Bool) {
        self.heating = refill
    }

    /// Set the refill actuator state value so that WatchApp can retrieve it.
    func setVentilationActuatorState(ventilation: Bool) {
        self.ventilation = ventilation
    }

    /// Set the refill actuator state value so that WatchApp can retrieve it.
    func setTankLevelSwitchPosition(position: Bool) {
        self.tank_level_switch = position
    }
    
    func sessionDidBecomeInactive(_ session: WCSession) {
        // Implement logic for session becoming inactive
    }
    
    func sessionDidDeactivate(_ session: WCSession) {
        // Implement logic for session deactivation
    }
    #endif
}
