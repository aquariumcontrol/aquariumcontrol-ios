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

@Observable
@MainActor
class GetData {
    enum APIError: Error {
        case invalidProfile
        case invalidURL
        case httpError(statusCode: Int)
        case decodingError(Error)
        case encodingError
    }

    /// Modern async method to fetch and decode data using Basic Auth and Actions
    /// - Parameters:
    ///   - objectType: The Decodable type to return
    ///   - serverProfile: The server configuration
    ///   - subPage: The file to request (default: "api.php")
    ///   - action: The API action to perform (e.g. "load_feed_profiles")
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

@MainActor
class DependencyInjection {
    static let shared = DependencyInjection()
    
    let iosComponent: IosComponent
    
    private init() {
        print("DependencyInjection: Creating IosComponent")
        self.iosComponent = IosComponentFactoryKt.createIosComponent()
        print("DependencyInjection: IosComponent created")
    }
    
    var sessionManager: SessionManager { iosComponent.sessionManager }
    var serverProfileRepository: ServerProfileRepository { iosComponent.serverProfileRepository }
    var timeDataSeriesRepository: TimeDataRepository { iosComponent.timeDataRepository }
    var summaryRepository: SummaryRepository { iosComponent.summaryRepository }
    var refillRepository: RefillRepository { iosComponent.refillRepository }
    var refillHistoryRepository: RefillHistoryRepository { iosComponent.refillHistoryRepository }
    var ballingProfilesRepository: BallingProfilesRepository { iosComponent.ballingProfilesRepository }
    var ballingHistoryRepository: BallingHistoryRepository { iosComponent.ballingHistoryRepository }
    var feedProfilesRepository: FeedProfilesRepository { iosComponent.feedProfilesRepository }
    var feedScheduleRepository: FeedScheduleRepository { iosComponent.feedScheduleRepository }
    var feedHistoryRepository: FeedHistoryRepository { iosComponent.feedHistoryRepository }
    var heatingSetValsRepository: HeatingSetValsRepository { iosComponent.heatingSetValsRepository }
    var heatingStatsRepository: HeatingStatsRepository { iosComponent.heatingStatsRepository }
    var scheduleRepository: ScheduleRepository { iosComponent.scheduleRepository }
    var timeDataRepository: TimeDataRepository { iosComponent.timeDataRepository }
    var ventilationSetValsRepository: VentilationSetValsRepository { iosComponent.ventilationSetValsRepository }
}

@MainActor class FlowCollector<T>: Kotlinx_coroutines_coreFlowCollector {
    let callback: (T) -> Void
    init(callback: @escaping (T) -> Void) { self.callback = callback }
    nonisolated func emit(value: Any?, completionHandler: @escaping (Error?) -> Void) {
        Task { @MainActor in
            self.emitIsolated(value: value)
        }
        completionHandler(nil)
    }

    func emitIsolated(value: Any?) {
        if let v = value as? T {
            callback(v)
        }
        /* completionHandler(nil) moved out */
    }
}
