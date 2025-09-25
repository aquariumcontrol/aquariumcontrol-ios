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
    
    // WatchConnectivityManager is instantiated here to activate the session
    // as soon as the app launches.
    private var watchConnectivityManager = WatchConnectivityManager.shared
    
    var body: some Scene {

        WindowGroup {
            MainView<ServerProfileData>()
                .environment(\.managedObjectContext, ServerProfileData.container.viewContext)
                .environmentObject(serverProfileData)
        }
    }
}
