//
//  GetData.swift
//  AquariumControl
//
//  Created by Uwe Martin on 21.08.23.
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

import Foundation
import Observation
import SharedAquariumControl

/// A class for fetching data from the API.
@Observable
@MainActor
class GetData {
    /// Errors that can occur during API requests.
    enum APIError: Error {
        /// The server profile is invalid.
        case invalidProfile
        /// The URL is invalid.
        case invalidURL
        /// An HTTP error occurred with the specified status code.
        case httpError(statusCode: Int)
        /// A decoding error occurred.
        case decodingError(Error)
        /// An encoding error occurred.
        case encodingError
    }

    /// Modern async method to fetch and decode data using Basic Auth and Actions
    /// - Parameters:
    ///   - objectType: The Decodable type to return
    ///   - serverProfile: The server configuration
    ///   - subPage: The file to request (default: "api.php")
    ///   - action: The API action to perform (e.g. "load_feed_profiles")
    ///   - parameters: Optional query parameters for the request.
    /// - Returns: The decoded object of type `T`.
    func decodedAsync<T: Decodable>(
        _ objectType: T.Type,
        serverProfile: SharedAquariumControl.ControllerProfile,
        subPage: String = "api.php", // Default to the central API entry point
        action: String? = nil,
        parameters: [String: String]? = nil
    ) async throws -> T {
        // 1. Validate Profile and Address
        let address = serverProfile.address
        guard !address.isEmpty else {
            print("GetData: Invalid server profile")
            throw APIError.invalidProfile
        }
        
        // 2. Safely Construct URL with Query Parameters
        var components = URLComponents()
        components.scheme = "http"
        components.host = address
        components.port = Int(serverProfile.port)
        // Ensure subPage starts with a "/"
        if subPage.hasPrefix("/") {
            components.path = subPage
        } else {
            components.path = "/" + subPage
        }

        // Build Query Items
        var queryItems: [URLQueryItem] = []
        if let action = action {
            queryItems.append(URLQueryItem(name: "action", value: action))
        }
        if let params = parameters {
            for (key, value) in params {
                queryItems.append(URLQueryItem(name: key, value: value))
            }
        }
        if !queryItems.isEmpty {
            components.queryItems = queryItems
        }
        
        guard let url = components.url else {
            print("GetData: Could not create URL object. Address=\(address) Port=\(serverProfile.port) subPage=\(subPage)")
            throw APIError.invalidURL
        }

        // 3. Configure Request with Authentication
        var request = URLRequest(url: url)
        request.httpMethod = "GET"
        
        // Basic Authentication Logic
        let userName = serverProfile.user
        let passWord = serverProfile.password
        let loginString = "\(userName):\(passWord)"
        
        guard let loginData = loginString.data(using: .utf8) else {
            throw APIError.encodingError
        }
        let base64LoginString = loginData.base64EncodedString()
        request.setValue("Basic \(base64LoginString)", forHTTPHeaderField: "Authorization")

        // 4. Perform Network Request
        let (data, response) = try await URLSession.shared.data(for: request)
        
        // 5. Check HTTP Status Code
        if let httpResponse = response as? HTTPURLResponse, !(200...299).contains(httpResponse.statusCode) {
            print("GetData: HTTP Error \(httpResponse.statusCode)")
            throw APIError.httpError(statusCode: httpResponse.statusCode)
        }

        print("GetData: data received from API: \(data)")
        
        // 6. Decode
        do {
            let decodedObject = try JSONDecoder().decode(T.self, from: data)
            return decodedObject
        } catch {
            print("GetData: Decoding error for \(subPage)?action=\(action ?? ""): \(error)")
            throw APIError.decodingError(error)
        }
    }
}

/// A class for managing dependency injection.
@MainActor
class DependencyInjection {
    /// The shared singleton instance.
    static let shared = DependencyInjection()
    
    /// The iOS component for shared logic.
    let iosComponent: IosComponent
    
    /// Initializes the dependency injection system.
    private init() {
        print("DependencyInjection: Creating IosComponent")
        self.iosComponent = IosComponentFactoryKt.createIosComponent()
        print("DependencyInjection: IosComponent created")
    }
    
    /// The session manager.
    var sessionManager: SessionManager { iosComponent.sessionManager }
    /// The server profile repository.
    var serverProfileRepository: ServerProfileRepository { iosComponent.serverProfileRepository }
    /// The time data series repository.
    var timeDataSeriesRepository: TimeDataRepository { iosComponent.timeDataRepository }
    /// The summary repository.
    var summaryRepository: SummaryRepository { iosComponent.summaryRepository }
    /// The refill repository.
    var refillRepository: RefillRepository { iosComponent.refillRepository }
    /// The refill history repository.
    var refillHistoryRepository: RefillHistoryRepository { iosComponent.refillHistoryRepository }
    /// The balling profiles repository.
    var ballingProfilesRepository: BallingProfilesRepository { iosComponent.ballingProfilesRepository }
    /// The balling history repository.
    var ballingHistoryRepository: BallingHistoryRepository { iosComponent.ballingHistoryRepository }
    /// The feed profiles repository.
    var feedProfilesRepository: FeedProfilesRepository { iosComponent.feedProfilesRepository }
    /// The feed schedule repository.
    var feedScheduleRepository: FeedScheduleRepository { iosComponent.feedScheduleRepository }
    /// The feed history repository.
    var feedHistoryRepository: FeedHistoryRepository { iosComponent.feedHistoryRepository }
    /// The heating set values repository.
    var heatingSetValsRepository: HeatingSetValsRepository { iosComponent.heatingSetValsRepository }
    /// The heating statistics repository.
    var heatingStatsRepository: HeatingStatsRepository { iosComponent.heatingStatsRepository }
    /// The schedule repository.
    var scheduleRepository: ScheduleRepository { iosComponent.scheduleRepository }
    /// The time data repository.
    var timeDataRepository: TimeDataRepository { iosComponent.timeDataRepository }
    /// The ventilation set values repository.
    var ventilationSetValsRepository: VentilationSetValsRepository { iosComponent.ventilationSetValsRepository }
}

/// A collector for Kotlin coroutine flows.
@MainActor class FlowCollector<T>: Kotlinx_coroutines_coreFlowCollector {
    /// The callback to execute when a value is emitted.
    let callback: (T) -> Void
    /// Initializes a new flow collector.
    /// - Parameter callback: The callback to execute when a value is emitted.
    init(callback: @escaping (T) -> Void) { self.callback = callback }
    /// Emits a value to the collector.
    /// - Parameters:
    ///   - value: The value to emit.
    ///   - completionHandler: A completion handler to call when emission is complete.
    nonisolated func emit(value: Any?, completionHandler: @escaping (Error?) -> Void) {
        Task { @MainActor in
            self.emitIsolated(value: value)
        }
        completionHandler(nil)
    }

    /// Emits a value to the collector in an isolated context.
    /// - Parameter value: The value to emit.
    func emitIsolated(value: Any?) {
        if let v = value as? T {
            callback(v)
        }
        /* completionHandler(nil) moved out */
    }
}
