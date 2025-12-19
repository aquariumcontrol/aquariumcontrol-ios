//
//  FeedScheduleService.swift
//  AquariumControl
//
//  Created by Uwe Martin on 17.09.23.
//  Refactored on 04.01.2025
//

import Foundation

enum FeedScheduleService {
    
    enum FeedScheduleError: Error {
        case invalidProfile
        case serverError(String)
    }
    
    // Helper formatter for sending dates to SQL
    private static let sqlParamFormatter: DateFormatter = {
        let df = DateFormatter()
        df.locale = Locale(identifier: "en_US_POSIX")
        df.dateFormat = "yyyy-MM-dd HH:mm:ss"
        return df
    }()

    // MARK: - Create Entry
    static func createEntry(
        serverProfile: ServerProfile?,
        feedProfile: any FeedProfileProvider,
        date: Date,
        isDaily: Bool
    ) async throws {
        guard let serverProfile = serverProfile else { throw FeedScheduleError.invalidProfile }
        
        let timestampStr = DateFormatter.defaultDisplayFormatter.string(from: date)
        let isDailyInt = isDaily ? 1 : 0
        
        let parameters: [String: Any] = [
            FeedApiParameter.profileId.rawValue: feedProfile.profileId,
            FeedApiParameter.timestamp.rawValue: timestampStr,
            FeedApiParameter.isWeekly.rawValue: 0,
            FeedApiParameter.isDaily.rawValue: isDailyInt,
        ]
        
        try await PostData.send(
            serverProfile: serverProfile,
            subPage: "api.php",
            action: "create_feed_schedule_entry",
            parameters: parameters
        )
    }
    
    // MARK: - Remove Entry
    static func removeEntry(
        serverProfile: ServerProfile?,
        entry: FeedScheduleEntry
    ) async throws {
        guard let serverProfile = serverProfile else { throw FeedScheduleError.invalidProfile }
        
        let timestampStr = DateFormatter.defaultDisplayFormatter.string(from: entry.timestamp)
        
        let parameters: [String: Any] = [
            "timestamp": timestampStr
        ]
        
        try await PostData.send(
            serverProfile: serverProfile,
            subPage: "api.php",
            action: "delete_feed_schedule_entry",
            parameters: parameters
        )
    }
}
