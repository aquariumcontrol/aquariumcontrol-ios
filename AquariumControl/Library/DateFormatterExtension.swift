//
//  DateFormatterExtension.swift
//  AquariumControl
//
//  Created by Uwe Martin on 16.12.25.
//

import Foundation

extension DateFormatter {
    static let defaultDisplayFormatter: DateFormatter = {
        let formatter = DateFormatter()
        formatter.dateFormat = "yyyy-MM-dd HH:mm:ss"
        formatter.timeZone = TimeZone(abbreviation: "UTC")
        return formatter
    }()
}
