//
//  ServerProfileMockData.swift
//  AquariumControl
//
//  Created by Uwe Martin on 09.11.23.
//

import Foundation

class ServerProfileMockData: ServerProfileDataProvider {
    var serverProfileSelection: ServerProfile?
    
    func setDefaultServerProfileUUID(defaultServerProfileUUID: UUID?) {
    }

    func isDefaultProfile(serverProfile: ServerProfile) -> Bool {
        return false
    }
}
