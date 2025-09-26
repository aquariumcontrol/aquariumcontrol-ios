//
//  OverviewGetData.swift
//  AquariumControl
//
//  Created by Uwe Martin on 06.08.23.
//

import Foundation
import Combine

@MainActor class SummaryGetData: SummaryDataProvider {
    @Published var tableData: SummaryData
    var serverProfile: ServerProfile;
    
    // A published property to indicate when the data is being fetched
    @Published var isFetching = false
    
    // Private constant for the API subpage
    private let subPage = "getDataOverview.php"
    
    // An optional property to hold the cancellable for the Combine subscription
    private var cancellable: AnyCancellable?
    
    func setTableData(tableData: SummaryData) {
        self.tableData = tableData
        // Send the updated data to the Watch.
        if let temperature = Double(tableData.tempWater) {
            WatchConnectivityManager.shared.setTemperature(temperature: temperature)
        }
        if let heating = Bool(tableData.heating) {
            WatchConnectivityManager.shared.setHeatingActuatorState(heating: heating)
        }
        if let ventilation = Bool(tableData.surfaceVentilation) {
            WatchConnectivityManager.shared.setVentilationActuatorState(ventilation: ventilation)
        }        
    }
    
    // public method to trigger a data fetch for allowing WatchOS to retrieve data
    func fetchData() {
        guard !isFetching else {
            return // Prevent multiple simultaneous fetches
        }
        
        isFetching = true
        
        GetData().decoded(SummaryData.self, serverProfile: serverProfile, subPage: subPage) {
            data in
            Task {
                self.tableData = data
                self.isFetching = false
            }
        }
    }
    
    init(serverProfile : ServerProfile) {
        self.tableData = SummaryData()
        self.serverProfile = serverProfile
        fetchData()
    }
}
