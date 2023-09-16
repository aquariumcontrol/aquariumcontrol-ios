//
//  FeedProfilePostNewName.swift
//  AquariumControl
//
//  Created by Uwe Martin on 16.09.23.
//

import Foundation

@MainActor class FeedProfilePostNewName: ObservableObject {
    private let feedProfileGetData: FeedProfileGetData
    static let characterSet = CharacterSet(charactersIn: "abcdefghijklmnopqrstuvwxyzABCDEFGHIJKLMNOPQRSTUVWXYZ0123456789")

    
    static func checkNameIsInvalid(newName: String) -> Bool {
        // inspired by https://stackoverflow.com/questions/27703039/check-if-string-contains-special-characters-in-swift
        if (newName.isEmpty) {
            print("FeedProfilePostNewName: feed profile name is empty.")
            return true
        }
        let result = newName.rangeOfCharacter(from: characterSet.inverted) != nil
        //print("FeedProfilePostNewName: Testing string \(newName), result is \(result ? "not OK" : "OK")")
        return result
    }
    
    func completionHandler() {
        print("FeedProfilePostNewName: Completion handler called.")
        feedProfileGetData.loadData()
    }
    
    init(serverProfile: ServerProfile?, newName : String, feedProfileGetData: FeedProfileGetData) {
        self.feedProfileGetData = feedProfileGetData
        
        let subPage = "createFeedProfile.php"
        
        // setup dictionary with additional parameters
        let additionalParameters: [String: String] = [
            FeedProfilePostLabel.profileName.rawValue: newName,
        ]

        _ = PostData(serverProfile: serverProfile, subPage: subPage, additionalParameters:additionalParameters, completionHandler: completionHandler)
    }
}
