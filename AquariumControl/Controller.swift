//
//  Controller.swift
//  AquariumControl
//
//  Created by Uwe Martin on 06.07.23.
//

import Foundation

struct Controller : Identifiable, Hashable {
    let name: String
    let id = UUID()
    let hostName: String
    let userName : String
    let password : String
    var isDefault : Bool
}
