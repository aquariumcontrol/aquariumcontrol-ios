//
//  FeedScheduleEntryContainer.swift
//  AquariumControl
//
//  Created by Uwe Martin on 22.05.26.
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
import SharedAquariumControl

struct FeedScheduleEntryContainer: Identifiable {
    var feedScheduleEntry: FeedScheduleEntry

    var id: String {
        "\(feedScheduleEntry.timestamp)-\(feedScheduleEntry.profileId)"
    }
    
    var timestamp: Date {
        Date(timeIntervalSince1970: TimeInterval(feedScheduleEntry.timestamp) / 1000.0)
    }
    
    var stringRepresentation: String {
        let timeString = DateFormatter.defaultDisplayFormatter.string(from: timestamp)
        let repeatString = feedScheduleEntry.isDaily ? "Daily" : "Once"
        return "\(timeString): \(self.feedScheduleEntry.profileName) [\(repeatString)]"
    }
    
    init(feedScheduleEntry: FeedScheduleEntry) {
        self.feedScheduleEntry = feedScheduleEntry
    }
    
    // Init for Preview/Mock
    init(timestamp: Date, profileName: String, profileId: Int, isDaily: Bool, isWeekly: Bool) {
        self.feedScheduleEntry = FeedScheduleEntry(
            timestamp: Int64(timestamp.timeIntervalSince1970 * 1000),
            profileId: Int32(profileId),
            profileName: profileName,
            isDaily: isDaily
        )
    }
}
