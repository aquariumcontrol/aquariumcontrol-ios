//
//  ServerProfileDataProvider.swift
//  AquariumControl
//
//  Created by Uwe Martin on 09.11.23.
//

import Foundation

protocol ServerProfileDataProvider: ObservableObject {
    nonisolated var serverProfileSelection: ServerProfile? { get set }

    func setDefaultServerProfileUUID(defaultServerProfileUUID: UUID?)
    
    func isDefaultProfile(serverProfile: ServerProfile) -> Bool
}
