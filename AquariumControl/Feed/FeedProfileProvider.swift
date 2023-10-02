//
//  FeedProfileProvider.swift
//  AquariumControl
//
//  Created by Uwe Martin on 02.10.23.
//

import Foundation

protocol FeedProfileProvider {
    var phases : [FeedProfilePhase] { get }
    var profileName: String { get }
    var profileId: Int { get }
}
