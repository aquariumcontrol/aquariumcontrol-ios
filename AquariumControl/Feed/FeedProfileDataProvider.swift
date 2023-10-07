//
//  FeedProfileDataProvider.swift
//  AquariumControl
//
//  Created by Uwe Martin on 04.10.23.
//

import Foundation

protocol FeedProfileDataProvider: ObservableObject {
   
    nonisolated var feedProfileDataContainer: FeedProfileDataContainer { get set }
}
