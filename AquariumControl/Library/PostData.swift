//
//  PostData.swift
//  AquariumControl
//
//  Created by Uwe Martin on 22.08.23.
//
// inspired by https://stackoverflow.com/questions/26364914/http-request-in-swift-with-post-method

import Foundation

enum PostLabel: String {
    case user = "username"
    case password = "password"
}

class PostData: ObservableObject {
    let apiVersion = "v01"
    
    init(serverProfile: ServerProfile?, subPage: String, additionalParameters: [String: String]?, completionHandler: @escaping () -> (Void)) {
        guard
            let serverProfile = serverProfile
        else {
            print ("PostData: Invalid server profile.")
            return
        }

        // encode additional parameters in URL
        var subPageWithAddParams = subPage
        if (additionalParameters != nil) {
            subPageWithAddParams = subPageWithAddParams + "?"
            for additionalParameter in additionalParameters! {
                subPageWithAddParams = subPageWithAddParams + "\(additionalParameter.key)=\(additionalParameter.value)&"
            }
        }

        if let url = URL(string: "http://\(serverProfile.serverAddress!):\(serverProfile.port)/aquarium-web/api/\(apiVersion)/\(subPageWithAddParams)") {
            var request = URLRequest(url: url)
            request.setValue("application/x-www-form-urlencoded", forHTTPHeaderField: "Content-Type")
            request.setValue("application/json", forHTTPHeaderField: "Accept")
            request.httpMethod = "POST"
            
            // get base parameters (unwrapping)
            let userName = serverProfile.userName ?? "anonymous"
            let passWord = serverProfile.passWord ?? "password"
            
            // setup dictionary with base parameters
            let parameters: [String: String] = [
                PostLabel.user.rawValue: userName,
                PostLabel.password.rawValue: passWord
            ]
                        
            request.httpBody = parameters.percentEncoded()
            
            let task = URLSession.shared.dataTask(with: request) { data, response, error in
                guard
                    //let data = data,
                    let response = response as? HTTPURLResponse,
                    error == nil
                else {                                                               // check for fundamental networking error
                    print("error", error ?? URLError(.badServerResponse))
                    return
                }
                
                guard (200 ... 299) ~= response.statusCode else {                    // check for http errors
                    print("PostData: statusCode should be 2xx, but is \(response.statusCode)")
                    print("PostData: response = \(response)")
                    return
                }
                
                completionHandler()
                /*
                // do whatever you want with the `data`, e.g.:
                
                do {
                    let responseObject = try JSONDecoder().decode(ResponseObject<Foo>.self, from: data)
                    print(responseObject)
                } catch {
                    print(error) // parsing error
                    
                    if let responseString = String(data: data, encoding: .utf8) {
                        print("responseString = \(responseString)")
                    } else {
                        print("unable to parse response as string")
                    }
                }
                 */
            }
            
            task.resume()
        } else {
            print("PostData: failed to create URL")
        }
    }
}

struct ResponseObject<T: Decodable>: Decodable {
    let form: T    // often the top level key is `data`, but in the case of https://httpbin.org, it echos the submission under the key `form`
}

/*
struct Foo: Decodable {
    let id: String
    let name: String
}
*/

extension Dictionary {
    func percentEncoded() -> Data? {
        map { key, value in
            let escapedKey = "\(key)".addingPercentEncoding(withAllowedCharacters: .urlQueryValueAllowed) ?? ""
            let escapedValue = "\(value)".addingPercentEncoding(withAllowedCharacters: .urlQueryValueAllowed) ?? ""
            return escapedKey + "=" + escapedValue
        }
        .joined(separator: "&")
        .data(using: .utf8)
    }
}

extension CharacterSet {
    static let urlQueryValueAllowed: CharacterSet = {
        let generalDelimitersToEncode = ":#[]@" // does not include "?" or "/" due to RFC 3986 - Section 3.4
        let subDelimitersToEncode = "!$&'()*+,;="
        
        var allowed: CharacterSet = .urlQueryAllowed
        allowed.remove(charactersIn: "\(generalDelimitersToEncode)\(subDelimitersToEncode)")
        return allowed
    }()
}
