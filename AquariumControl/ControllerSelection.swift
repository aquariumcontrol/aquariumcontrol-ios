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
        Controller(name: "Internal"),
        Controller(name: "External")
    ]
}

struct ControllerSelectionMenu: View {
    @Binding var controllers: [Controller]
    @EnvironmentObject var controllerSelectionNavigationModel: ControllerSelectionNavigationModel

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
                    NavigationLink(destination: ControllerSetup()) {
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
