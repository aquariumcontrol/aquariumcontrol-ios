//
//  LibTests.swift
//  AquariumControlTests
//
//  Created by Uwe Martin on 05.11.23.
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

@testable import AquariumControl

/// Snapshot-tests shared reusable SwiftUI components (RangedValueSliderView, RangedTimeSliderView, DecNumTextFieldView, SectionHeaderView, and CompactSignalRow) across states in light and dark mode.
// [utest->SW_REQ__ios__kmp_di_and_flow_bridge]
final class LibTests: XCTestCase {
    // Set this to true temporarily to renew all reference snapshots in this file
    let recordMode = false

    @MainActor
    func testRangedValueSliderViewSnapshots() throws {
        assertThemeSnapshots(
            for: RangedValueSlider_Previews.snapshots,
            platformName: "iOS",
            layout: .fixed(width: 400, height: 800),
            record: recordMode
        )
    }

    @MainActor
    func testRangedTimeSliderViewSnapshots() throws {
        assertThemeSnapshots(
            for: RangedTimeSlider_Previews.snapshots,
            platformName: "iOS",
            layout: .fixed(width: 400, height: 800),
            record: recordMode
        )
    }

    @MainActor
    func testDecNumTextFieldViewSnapshots() throws {
        assertThemeSnapshots(
            for: DecNumTextField_Previews.snapshots,
            platformName: "iOS",
            layout: .fixed(width: 400, height: 800),
            record: recordMode
        )
    }

    @MainActor
    func testSectionHeaderViewSnapshots() throws {
        assertThemeSnapshots(
            for: SectionHeader_Previews.snapshots,
            platformName: "iOS",
            layout: .fixed(width: 400, height: 800),
            record: recordMode
        )
    }
    
    @MainActor
    func testCompactSignalRowSnapshots() throws {
        assertThemeSnapshots(
            for: CompactSignalRow_Previews.snapshots,
            platformName: "iOS",
            layout: .fixed(width: 400, height: 800),
            record: recordMode
        )
    }
}
