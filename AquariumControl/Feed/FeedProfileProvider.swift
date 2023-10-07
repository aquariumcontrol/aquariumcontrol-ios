//
//  FeedProfileProvider.swift
//  AquariumControl
//
//  Created by Uwe Martin on 02.10.23.
//

import Foundation

protocol FeedProfileProvider: ObservableObject, Identifiable {
    var id: UUID { get }
    var phases: [FeedProfilePhase] { get set }
    var profileName: String { get }
    var profileId: Int { get }
}
