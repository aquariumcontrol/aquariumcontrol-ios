//
//  PostData.swift
//  AquariumControl
//
//  Created by Uwe Martin on 22.08.23.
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
import SharedAquariumControl

enum PostData {
    
    static let apiVersion = "v01"
    
    enum PostError: Error {
        case invalidProfile
        case invalidURL
        case encodingError
        case httpError(statusCode: Int)
        case noResponse
    }

    /// Sends a POST request compatible with the API (JSON Body + Basic Auth + GET parameters)
    /// - Parameters:
    ///   - serverProfile: The server configuration (host, port, user, pass)
    ///   - subPage: The API file (default "api.php")
    ///   - action: The value for the `?action=` query parameter (e.g. "update_balling_set_vals")
    ///   - parameters: Dictionary of values to be sent as the JSON body
    ///   - getParameters: Dictionary of values to be sent as GET parameters
    
    static func send(
        serverProfile: SharedAquariumControl.ControllerProfile,
        subPage: String = "api.php",
        action: String,
        parameters: [String: Any],
        getParameters: [String: String]? = nil,
    ) async throws {
        
        // Validate Profile
        let address = serverProfile.address
        guard !address.isEmpty else {
            print("PostData: Invalid server profile.")
            throw PostError.invalidProfile
        }
        
        // Build URL with Query Parameter for Action
        // The API routes requests based on ?action=...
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

        // Initialize query items with the mandatory action
        var queryItems = [URLQueryItem(name: "action", value: action)]
        // Append additional GET parameters if provided
        if let getParams = getParameters {
            for (key, value) in getParams {
                print ("PostData: Encording \(key) : \(value) as GET parameter")
                queryItems.append(URLQueryItem(name: key, value: value))
            }
        }
        components.queryItems = queryItems

        guard let url = components.url else {
            print("PostData: Failed to create URL")
            throw PostError.invalidURL
        }

        // Configure Request Headers
        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type") //
        request.setValue("application/json", forHTTPHeaderField: "Accept")
        
        // Add Basic Authentication
        // The API checks PHP_AUTH_USER which requires the Authorization header
        let userName = serverProfile.user
        let passWord = serverProfile.password
        let loginString = "\(userName):\(passWord)"
        
        if let loginData = loginString.data(using: .utf8) {
            let base64LoginString = loginData.base64EncodedString()
            request.setValue("Basic \(base64LoginString)", forHTTPHeaderField: "Authorization")
        }
        
        // Serialize Parameters to JSON Body
        // The API reads parameters via json_decode(file_get_contents('php://input'))
        do {
            let jsonData = try JSONSerialization.data(withJSONObject: parameters, options: [])
            request.httpBody = jsonData
        } catch {
            print("PostData: Failed to encode parameters to JSON")
            throw PostError.encodingError
        }
        
        // Execute Request
        let (_, response) = try await URLSession.shared.data(for: request)
        
        // Validate HTTP Status
        guard let httpResponse = response as? HTTPURLResponse else {
            throw PostError.noResponse
        }
        
        if !(200...299).contains(httpResponse.statusCode) {
            print("PostData: HTTP Error \(httpResponse.statusCode)")
            throw PostError.httpError(statusCode: httpResponse.statusCode)
        }
    }
}
