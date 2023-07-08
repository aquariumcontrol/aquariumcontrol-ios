//
//  ControllerSelection.swift
//  AquariumControl
//
//  Created by Uwe Martin on 27.06.23.
//

import SwiftUI

class ControllerSelectionNavigationModel : ObservableObject {
    @Published var selectedControllerSelection: Controller?
}

class ControllerSelectionData: ObservableObject {
    @Published var controllerSelections: [Controller] = [
        Controller(name: "Internal", hostName: "internal.server.com", userName: "user1", password: "xyz", isDefault: true),
        Controller(name: "External", hostName: "external.server.com", userName: "user2", password: "xyz", isDefault: false)
    ]
    
    func addNewController (newController : Controller) {
        if (newController.isDefault) {
            for var controllerSelection in controllerSelections {
                controllerSelection.isDefault = false
            }
        }
        controllerSelections.append(newController)
    }
}

struct ControllerSelectionMenu: View {
    @Binding var controllers: [Controller]
    @EnvironmentObject var controllerSelectionNavigationModel: ControllerSelectionNavigationModel
    @EnvironmentObject var controllerSelectionData : ControllerSelectionData
    
    var body: some View {
        NavigationView() {
            List(selection: $controllerSelectionNavigationModel.selectedControllerSelection) {
                Section("Available Controller") {
                    ForEach(controllers) { ControllerSelection in
                        HStack {
                            Button("\(ControllerSelection.name)") {
                                controllerSelectionNavigationModel.selectedControllerSelection = ControllerSelection
                                print("Controller \(ControllerSelection.name) selected")
                            }
                        }
                    }
                }
                Section("Setup") {
                    NavigationLink(destination: ControllerSetup().environmentObject(controllerSelectionData)) {
                        Button("Setup new controller") {
                            controllerSelectionNavigationModel.selectedControllerSelection = nil
                            print("New controller selected")
                        }
                    }
                }
            }
        }
    }
}

struct ControllerSelectionMenuContainer: View {
    @StateObject var controllerSelectionDataPreview = ControllerSelectionData()
    @StateObject var controllerSelectionNavigationModelPreview = ControllerSelectionNavigationModel()

    var body: some View {
        ControllerSelectionMenu(controllers: $controllerSelectionDataPreview.controllerSelections)
            .environmentObject(controllerSelectionNavigationModelPreview)
    }
}

struct ControllerSelection_Previews: PreviewProvider {

    static var previews: some View {
        ControllerSelectionMenuContainer()
    }
}
