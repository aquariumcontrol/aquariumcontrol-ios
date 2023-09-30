//
//  AquariumControlApp.swift
//  AquariumControl
//
//  Created by Uwe Martin on 25.06.23.
//

import SwiftUI

@main
struct AquariumControlApp: App {
    @StateObject private var serverProfileData = ServerProfileData()
    
    var body: some Scene {

        WindowGroup {
            MainView().environment(\.managedObjectContext, serverProfileData.container.viewContext).environmentObject(serverProfileData)
        }
    }
}
