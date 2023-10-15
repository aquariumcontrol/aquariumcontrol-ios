//
//  RefillGetData.swift
//  AquariumControl
//
//  Created by Uwe Martin on 22.08.23.
//

import Foundation

@MainActor class RefillHistoryGetData: RefillHistoryDataProvider {
    @Published var refillHistoryStringData: [RefillStringEvent]
    @Published var refillHistoryData: [RefillEvent]
    
    func setRefillHistoryData(refillHistoryData: [RefillEvent]) {
        self.refillHistoryData = refillHistoryData
    }
    
    init(serverProfile: ServerProfile?, scope: HistoryScope) {
        guard
            let serverProfile = serverProfile
        else {
            refillHistoryStringData = [RefillStringEvent]()
            refillHistoryData = [RefillEvent]()
            print ("RefillGetData: Invalid server profile.")
            return
        }

        var subPage: String
        switch(scope) {
            case .Day: subPage = "getRefillEvents24h.php"
            case .Week: subPage = "getRefillEvents7d.php"
        }
        
        self.refillHistoryData = [RefillEvent]()
        self.refillHistoryStringData = [RefillStringEvent]()
        
        GetData().decoded([RefillStringEvent].self, serverProfile: serverProfile, subPage: subPage) {
            data in
            var tempRefillData = [RefillEvent]()
            
            let dateFormatter = DateFormatter()
            dateFormatter.dateFormat = "yyyy-MM-dd HH:mm:ss"
            
            for stringSample in data {
                tempRefillData.append(RefillEvent(refillStringEvent: stringSample, dateFormatter: dateFormatter))
            }
            Task {
                self.setRefillHistoryData(refillHistoryData: tempRefillData)
            }
        }
    }
}
