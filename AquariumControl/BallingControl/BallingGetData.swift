//
//  BallingGetData.swift
//  AquariumControl
//
//  Created by Uwe Martin on 26.08.23.
//

import Foundation

@MainActor class BallingGetData: ObservableObject {
    @Published var ballingHistoryStringData: [BallingStringEvent]
    @Published var ballingHistoryData: [BallingEvent]
    
    func setBallingHistoryData(BallingHistoryData: [BallingEvent]) {
        self.ballingHistoryData = BallingHistoryData
    }
    
    init(serverProfile: ServerProfile?, scope: HistoryScope) {
        guard
            let serverProfile = serverProfile
        else {
            ballingHistoryStringData = [BallingStringEvent]()
            ballingHistoryData = [BallingEvent]()
            print ("GetData: Invalid server profile.")
            return
        }

        var subPage: String
        switch(scope) {
            case .Day: subPage = "getBallingEvents24h.php"
            case .Week: subPage = "getBallingEvents7d.php"
        }
        
        self.ballingHistoryData = [BallingEvent]()
        self.ballingHistoryStringData = [BallingStringEvent]()
        
        GetData().decoded([BallingStringEvent].self, serverProfile: serverProfile, subPage: subPage) {
            data in
            var tempBallingData = [BallingEvent]()
            
            let dateFormatter = DateFormatter()
            dateFormatter.dateFormat = "yyyy-MM-dd HH:mm:ss"
            
            for stringSample in data {
                tempBallingData.append(BallingEvent(ballingStringEvent: stringSample, dateFormatter: dateFormatter))
            }
            Task {
                self.setBallingHistoryData(BallingHistoryData: tempBallingData)
            }
        }
    }
}
