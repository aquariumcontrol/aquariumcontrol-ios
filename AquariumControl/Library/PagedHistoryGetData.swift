//
//  PagedHistoryGetData.swift
//  AquariumControl
//

import Foundation
import SharedAquariumControl
import Observation

struct LogStartResponse: Codable {
    let timestamp: String
}

@Observable
@MainActor
class PagedHistoryGetData<Event: HistoryEvent & Codable>: HistoryDataProvider {
    var historyData: [Event] = []
    var historyStartDate: Date?
    var isFetching: Bool = false
    
    private let serverProfile: SharedAquariumControl.ControllerProfile?
    private var lastLoadedDate: Date?
    private let initialDate: Date
    private let action: String
    private let startAction: String
    
    init(serverProfile: SharedAquariumControl.ControllerProfile?, initialDate: Date, action: String, startAction: String) {
        self.serverProfile = serverProfile
        self.initialDate = initialDate
        self.lastLoadedDate = initialDate
        self.action = action
        self.startAction = startAction
    }
    
    func loadStartDate() async {
        guard let serverProfile = serverProfile else { return }
        do {
            let response = try await GetData().decodedAsync(
                LogStartResponse.self,
                serverProfile: serverProfile,
                action: startAction
            )
            self.historyStartDate = DateFormatter.defaultDisplayFormatter.date(from: response.timestamp)
        } catch {
            print("PagedHistoryGetData: Error loading start date for \(startAction): \(error)")
        }
    }
    
    func loadData() async {
        historyData = []
        lastLoadedDate = initialDate
        await loadStartDate()
        await loadMoreData()
    }
    
    func loadMoreData() async {
        guard let serverProfile = serverProfile, !isFetching else { return }
        
        isFetching = true
        defer { isFetching = false }
        
        var foundData = false
        var daysSearched = 0
        let maxDaysToSearch = 180
        
        while !foundData && daysSearched < maxDaysToSearch {
            guard let dateToLoad = lastLoadedDate else { break }
            
            if let start = historyStartDate {
                let calendar = Calendar.current
                let dayToLoad = calendar.startOfDay(for: dateToLoad)
                let startDay = calendar.startOfDay(for: start)
                if dayToLoad < startDay {
                    break 
                }
            }

            let dateString = DateFormatter.apiDateFormatter.string(from: dateToLoad)
            
            do {
                let fetchedData = try await GetData().decodedAsync(
                    [Event].self,
                    serverProfile: serverProfile,
                    action: action,
                    parameters: ["date": dateString]
                )
                
                if !fetchedData.isEmpty {
                    self.historyData.append(contentsOf: fetchedData)
                    self.historyData.sort { $0.timestamp > $1.timestamp }
                    foundData = true
                }
            } catch {
                print("PagedHistoryGetData: Error loading data for \(dateString) (\(action)): \(error)")
                break
            }
            
            lastLoadedDate = Calendar.current.date(byAdding: .day, value: -1, to: dateToLoad)
            daysSearched += 1
        }
    }
}
