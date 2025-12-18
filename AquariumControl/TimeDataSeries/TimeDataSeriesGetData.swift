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
        
        // Calculate Time Window (Last 24h)
        let dateNow = Date()
        let date24hAgo = Calendar.current.date(byAdding: .day, value: -1, to: dateNow) ?? dateNow
        
        let dateFormatter = DateFormatter()
        dateFormatter.dateFormat = "yyyy-MM-dd"
        let timeFormatter = DateFormatter()
        timeFormatter.dateFormat = "HH:mm:ss"
        
        // Build Parameters for getDataStartStop.php
        let parameters: [String: String] = [
            "startdate": dateFormatter.string(from: date24hAgo),
            "starttime": timeFormatter.string(from: date24hAgo),
            "stopdate": dateFormatter.string(from: dateNow),
            "stoptime": timeFormatter.string(from: dateNow),
            "resolution": "day"
        ]
        
        do {
            // Fetch Raw Data
            // Note: subPage is "getDataStartStop.php". The previous code put params in URL,
            // but our new GetData supports a 'parameters' dictionary.
            let rawData = try await GetData().decodedAsync(
                [TimeDataSeriesRawSample].self,
                serverProfile: serverProfile,
                subPage: "getDataStartStop.php", //
                parameters: parameters
            )
            
            // Process into Charts
            self.displayData = TimeDataSeries(rawSamples: rawData)
            
        } catch {
            print("TimeDataSeriesGetData: Error loading data: \(error)")
        }
    }
}
