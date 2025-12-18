//
//  FeedProfileDataProvider.swift
//  AquariumControl
//
//  Created by Uwe Martin on 04.10.23.
//

import Foundation

@MainActor
protocol FeedProfileDataProvider: ObservableObject {
    var feedProfileData: [FeedProfile] { get set }
    
    func loadData() async
}
