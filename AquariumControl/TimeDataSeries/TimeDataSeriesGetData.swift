//
//  TimeDataSeriesGetData.swift
//  AquariumControl
//
//  Created by Uwe Martin on 06.08.23.
//

import Foundation

@MainActor class TimeDataSeriesGetData: TimeDataSeriesDataProvider {
    @Published var displayData: TimeDataSeries
    
    private let serverProfile: ServerProfile?
    
    init(serverProfile: ServerProfile?) {
        self.serverProfile = serverProfile
        self.displayData = TimeDataSeries()
    }
    
    func loadData() async {
        guard let serverProfile = serverProfile else { return }
                      
        do {
            // Fetch Raw Data
            // Note: subPage is "getDataStartStop.php". The previous code put params in URL,
            // but our new GetData supports a 'parameters' dictionary.
            let rawData = try await GetData().decodedAsync(
                [TimeDataSeriesRawSample].self,
                serverProfile: serverProfile,
                action: "load_time_data",
            )
            
            // Process into Charts
            self.displayData = TimeDataSeries(rawSamples: rawData)
            
        } catch {
            print("TimeDataSeriesGetData: Error loading data: \(error)")
        }
    }
}
