//
//  Topic.swift
//  AquariumControl
//
//  Created by Uwe Martin on 09.08.23.
//

import Foundation

struct Topic : Identifiable, Hashable {
    let name: String
    let image: String
    let id = UUID()
}
