//
//  ControllerSelection.swift
//  AquariumControl
//
//  Created by Uwe Martin on 27.06.23.
//

import SwiftUI
import CoreData

struct ServerProfileSelectionMenu: View {   
    @EnvironmentObject var serverProfileSelectionModel: ServerProfileSelectionModel 
    @FetchRequest(sortDescriptors: []) var serverProfiles : FetchedResults<ServerProfile>

    func longPressedAction() {
        print("long pressed")
    }
    
    func delete(at offsets: IndexSet) {
        print ("On Delete called")
    }

    var body: some View {
        VStack {
            Text("Selected profile: \(serverProfileSelectionModel.serverProfileSelection?.profileName ?? "None")")
            NavigationStack() {
                List(selection: $serverProfileSelectionModel.serverProfileSelection) {
                    Section("Available Controller") {
                        ForEach(serverProfiles) { serverProfile in
                            HStack {
                                Button("\(serverProfile.profileName!)") {
                                    serverProfileSelectionModel.serverProfileSelection = serverProfile
                                    print("Controller \(serverProfile.profileName!) selected")
                                }
                            }
                        }
                        .onDelete(perform: delete)
                    }
                    
                    Section("Setup") {
                        NavigationLink(destination: ServerProfileSetup()) {
                            Button("Setup new controller") {
                                serverProfileSelectionModel.serverProfileSelection = nil
                                print("New controller selected")
                            }
                        }
                    }
                }
                .toolbar {
                    EditButton()
                }
            }
        }
    }
}

struct ServerProfileSelectionMenuContainer: View {
    @StateObject var controllerSelectionDataPreview = ServerProfileData()
    @StateObject var controllerSelectionNavigationModelPreview = ServerProfileSelectionModel()

    var body: some View {
        ServerProfileSelectionMenu().environmentObject(controllerSelectionNavigationModelPreview)
    }
}

struct ServerProfileSelection_Previews: PreviewProvider {

    static var previews: some View {
        ServerProfileSelectionMenuContainer()
    }
}
