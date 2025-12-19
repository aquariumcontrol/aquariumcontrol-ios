//
//  VentilationControl.swift
//  AquariumControl
//
//  Created by Uwe Martin on 31.12.24.
//

import SwiftUI

struct VentilationView<ViewModelVentilationControl>: View where ViewModelVentilationControl: VentilationControlDataProvider {
    @ObservedObject var ventilationGetControlData: ViewModelVentilationControl
    @EnvironmentObject var serverProfileData: ServerProfileData

    var body: some View {
        ScrollView {
            VStack {
                VentilationControlView(ventilationGetControlData: ventilationGetControlData)
            }
            .padding()
        }
        .onAppear {
            Task {
                await ventilationGetControlData.loadData()
            }
        }
        .refreshable {
            await ventilationGetControlData.loadData()
        }
    }
}

#if arch(arm64) && DEBUG && canImport(PreviewSnapshots)
import PreviewSnapshots

struct Ventilation_Previews: PreviewProvider {
    static var previews: some View {
        snapshots.previews.previewLayout(.sizeThatFits)
    }
    
    static var snapshots: PreviewSnapshots<VentilationPreviewState> {
        PreviewSnapshots(
            configurations: [
                .init(name: "VentilationView - standard", state: VentilationPreviewState()),
            ],
            configure: { state in
                VentilationView(
                    ventilationGetControlData: state.ventilationGetControlData
                )
            }
        )
    }
    
    struct VentilationPreviewState {
        var ventilationGetControlData = VentilationControlMockData()
    }
}
#endif
