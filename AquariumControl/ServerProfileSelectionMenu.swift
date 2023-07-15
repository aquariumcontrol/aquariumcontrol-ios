//
//  ControllerSelection.swift
//  AquariumControl
//
//  Created by Uwe Martin on 27.06.23.
//

import SwiftUI
import CoreData

struct ServerProfileSelectionMenu: View {   
    @Environment(\.managedObjectContext) private var managedObjectContext
    @EnvironmentObject var serverProfileData: ServerProfileData
    @FetchRequest(sortDescriptors: []) var serverProfiles : FetchedResults<ServerProfile>

    func longPressedAction() {
        print("long pressed")
    }
    
    func delete(at offsets: IndexSet) {
        print ("On Delete called with indices ")
        for offset in offsets {
            print ("Index to be deleted: \(offset) ProfileName: \(serverProfiles[offset])")
            managedObjectContext.delete(serverProfiles[offset])
        }
        try? managedObjectContext.save()
    }

    var body: some View {
        VStack {
            Text("Selected profile: \(serverProfileData.serverProfileSelection?.profileName ?? "None")")
            NavigationStack() {
                List(selection: $serverProfileData.serverProfileSelection) {
                    Section("Available Controller") {
                        ForEach(serverProfiles) { serverProfile in
                            HStack {
                                Button("\(serverProfile.profileName!)") {
                                    serverProfileData.serverProfileSelection = serverProfile
                                    print("Controller \(serverProfile.profileName!) selected")
                                }
                                if serverProfileData.isDefaultProfile(serverProfile: serverProfile) {
                                    Image(systemName: "star").frame(maxWidth: .infinity, alignment: .trailing)
                                }
                            }
                        }
                        .onDelete(perform: delete)
                    }
                    
                    Section("Setup") {
                        NavigationLink(destination: ServerProfileSetup().environmentObject(serverProfileData)) {
                            Button("Setup new controller") {
                                serverProfileData.serverProfileSelection = nil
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
    @StateObject var serverProfileDataPreview = ServerProfileData()

    var body: some View {
        ServerProfileSelectionMenu().environmentObject(serverProfileDataPreview)
    }
}

struct ServerProfileSelection_Previews: PreviewProvider {

    static var previews: some View {
        ServerProfileSelectionMenuContainer()
    }
}
