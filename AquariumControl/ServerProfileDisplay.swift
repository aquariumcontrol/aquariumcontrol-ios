//
//  Controller.swift
//  AquariumControl
//
//  Created by Uwe Martin on 06.07.23.
//

import Foundation
import CoreData

struct ServerProfileDisplay : Identifiable, Hashable {
    let profileName: String
    let id : UUID
    let serverAddress: String
    let userName : String
    let passWord : String
    var isDefault : Bool
}
