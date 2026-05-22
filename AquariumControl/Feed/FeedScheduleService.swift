//
//  FeedScheduleService.swift
//  AquariumControl
//
//  Created by Uwe Martin on 17.09.23.
//  Refactored on 04.01.2025
//

/*
 * Copyright 2025 Uwe Martin
 *
 * Permission is hereby granted, free of charge, to any person obtaining a copy
 * of this software and associated documentation files (the "Software"), to deal
 * in the Software without restriction, including without limitation the rights
 * to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
 * copies of the Software, and to permit persons to whom the Software is
 * furnished to do so, subject to the following conditions:
 *
 * The above copyright notice and this permission notice shall be included in all
 * copies or substantial portions of the Software.
 *
 * THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
 * IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
 * FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
 * AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
 * LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
 * OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
 * SOFTWARE.
 */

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
        entry: FeedScheduleEntryContainer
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
