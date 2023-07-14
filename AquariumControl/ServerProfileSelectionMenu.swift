//
//  ControllerSelection.swift
//  AquariumControl
//
//  Created by Uwe Martin on 27.06.23.
//

import SwiftUI
import CoreData

struct ServerProfileSelectionMenu: View {
    @EnvironmentObject var serverProfileSelectionNavigationModel: ServerProfileSelectionNavigationModel
    @StateObject var serverProfileSelectionData = ServerProfileSelectionData()
    @StateObject private var serverProfileDataController = ServerProfileDataController(name: "ServerProfile")

    var body: some View {
        NavigationView() {
            List(selection: $serverProfileSelectionNavigationModel.serverProfileSelection) {
                Section("Available Controller") {
                    ForEach(serverProfileSelectionData.serverProfiles) { ControllerSelection in
                        HStack {
                            Button("\(ControllerSelection.profileName)") {
                                serverProfileSelectionNavigationModel.serverProfileSelection = ControllerSelection
                                print("Controller \(ControllerSelection.profileName) selected")
                            }
                        }
                    }
                }
                Section("Setup") {
                    NavigationLink(destination: ServerProfileSetup().environmentObject(serverProfileSelectionData)) {
                        Button("Setup new controller") {
                            serverProfileSelectionNavigationModel.serverProfileSelection = nil
                            print("New controller selected")
                        }
                    }
                }
            }
        }
    }
}

struct ServerProfileSelectionMenuContainer: View {
    @StateObject var controllerSelectionDataPreview = ServerProfileSelectionData()
    @StateObject var controllerSelectionNavigationModelPreview = ServerProfileSelectionNavigationModel()

    var body: some View {
        ServerProfileSelectionMenu().environmentObject(controllerSelectionNavigationModelPreview)
    }
}

struct ServerProfileSelection_Previews: PreviewProvider {

    static var previews: some View {
        ServerProfileSelectionMenuContainer()
    }
}
