//
//  XCTestCaseExtension.swift
//  AquariumControl
//
//  Created by Uwe Martin on 21.12.25.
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

import PreviewSnapshots
import PreviewSnapshotsTesting
import SnapshotTesting
import SwiftUI
import XCTest

#if os(iOS)
extension Snapshotting where Value: SwiftUI.View, Format == UIImage {
    /// Updated shared strategy to accept an optional layout override
    static func testStrategy(
        userInterfaceStyle: UIUserInterfaceStyle = .light,
        layout: SwiftUISnapshotLayout = .fixed(width: 800, height: 1200) // Default layout
    ) -> Self {
        let traits = UITraitCollection {
            $0.displayScale = 1
            $0.userInterfaceStyle = userInterfaceStyle
        }
        
        return .image(
            perceptualPrecision: 0.98,
            layout: layout, // Uses the passed or default layout
            traits: traits
        )
    }
}
#endif

extension XCTestCase {
    /// Asserts snapshots for both Light and Dark modes using the shared test strategy.
    @MainActor
    func assertThemeSnapshots<T>(
        for snapshots: PreviewSnapshots<T>,
        platformName: String,
        layout: SwiftUISnapshotLayout = .fixed(width: 800, height: 1200),
        record: Bool = false,
        file: StaticString = #file,
        testName: String = #function,
        line: UInt = #line
    ) {
        let effectiveRecord = record || ProcessInfo.processInfo.environment["SNAPSHOT_RECORD"] == "1"

        // 1. Test in Light Mode
        snapshots.assertSnapshots(
            as: .testStrategy(userInterfaceStyle: .light, layout: layout),
            named: "\(platformName)-light",
            record: effectiveRecord,
            file: file,
            testName: testName,
            line: line
        )
        
        // 2. Test in Dark Mode
        snapshots.assertSnapshots(
            as: .testStrategy(userInterfaceStyle: .dark, layout: layout),
            named: "\(platformName)-dark",
            record: effectiveRecord,
            file: file,
            testName: testName,
            line: line
        )
    }
}
