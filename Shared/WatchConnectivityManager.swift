//
//  WatchConnectivityManager.swift
//  AquariumControl
//
//  Created by Uwe Martin on 25.09.25.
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

import Combine
import Foundation
import WatchConnectivity
import SwiftUI

/// A protocol to define the contract for watch-to-phone and phone-to-watch communication.
protocol WatchConnectivityProtocol: AnyObject {
    func sendMessageToPhone(message: [String: Any])
}

final class WatchConnectivityManager: NSObject, WCSessionDelegate, ObservableObject {
    static let shared = WatchConnectivityManager()
    
    @Published var temperature: Double?
    @Published var refill: Bool?
    @Published var heating: Bool?
    @Published var ventilation: Bool?
    @Published var tank_level_switch: Bool?
    @Published var statusMessage: String = "Idle"
    
    private override init() {
        super.init()
        if WCSession.isSupported() {
            WCSession.default.delegate = self
            WCSession.default.activate()
        }
    }
    
    // MARK: - Outgoing Data (Phone -> Watch)
    
    /// Sends a dictionary of values to the watch.
    /// This is called by SummaryGetData whenever new data arrives.
    func pushSummaryToWatch(data: SummaryData) {
        let message: [String: Any] = [
            "temp": data.tempWater,
            "heating": data.heating,
            "ventilation": data.surfaceVentilation,
            "tankLevel": data.tankLevelSwitch,
            "timestamp": data.timestamp.timeIntervalSince1970
        ]
        
        if WCSession.default.isReachable {
            WCSession.default.sendMessage(message, replyHandler: nil) { error in
                print("WatchConnectivity: Error pushing data: \(error.localizedDescription)")
            }
        } else {
            // Transfer user info if watch isn't reachable right now
            WCSession.default.transferUserInfo(message)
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
    
    func session(_ session: WCSession, didReceiveMessage message: [String : Any], replyHandler: @escaping ([String : Any]) -> Void) {
        if message["request"] as? String == "fetchSummary" {
            // We need to access the active SummaryGetData instance.
            // In a real app, you might pass the provider to the manager or use a Notification.
            DispatchQueue.main.async {
                self.statusMessage = "Fetching for Watch..."
                
                // This notification approach allows SummaryGetData to listen and react
                NotificationCenter.default.post(name: .requestSummaryUpdate, object: nil)
                
                // Reply immediately that request was received
                replyHandler(["status": "fetching"])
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

extension Notification.Name {
    static let requestSummaryUpdate = Notification.Name("requestSummaryUpdate")
}
