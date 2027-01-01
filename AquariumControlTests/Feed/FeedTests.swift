//
//  FeedTests.swift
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

import PreviewSnapshotsTesting
import SnapshotTesting
import SwiftUI
import XCTest
import SharedAquariumControl
import PreviewSnapshots

@testable import AquariumControl

/// Snapshot- and unit-tests Feed SwiftUI screens (FeedView, profile creation/modification, phase subsections, feed profile chart, schedule entry creation/removal, paged FeedHistoryView) and feed profile name validation in light and dark mode.
// [utest->SW_REQ__ios__ui_feed_manager]
final class FeedTests: XCTestCase {
    // Set this to true temporarily to renew references
    let recordMode = false

    func testFeedProfileNameValidationLengthLimit() {
        XCTAssertEqual(FeedProfileValidation.maxProfileNameLength, 12)
        XCTAssertFalse(FeedProfileValidation.isValidProfileName(""))
        XCTAssertFalse(FeedProfileValidation.isValidProfileName("Standard Feed"))
        XCTAssertFalse(FeedProfileValidation.isValidProfileName("Feed-1"))
        XCTAssertTrue(FeedProfileValidation.isValidProfileName("HeavyFeed"))
        XCTAssertTrue(FeedProfileValidation.isValidProfileName("StandardFeed"))
        XCTAssertFalse(FeedProfileValidation.isValidProfileName("StandardFeed1"))
        XCTAssertEqual(FeedProfileValidation.clampedProfileName("HeavyFeed"), "HeavyFeed")
        XCTAssertEqual(FeedProfileValidation.clampedProfileName("StandardFeed123"), "StandardFeed")
    }

    @MainActor
    func testFeedProfileElementsPhaseSubSectionViewSnapshot() throws {
        let snapshots: PreviewSnapshots<AquariumControl.FeedProfileElementsPhaseSubSection_Previews.PhaseStateMock> = FeedProfileElementsPhaseSubSection_Previews.snapshots
        assertThemeSnapshots(
            for: snapshots,
            platformName: "iOS",
            layout: .fixed(width: 400, height: 800),
            record: recordMode
        )
    }

    @MainActor
    func testFeedProfileModificationElementsViewSnapshot() throws {
        let snapshots: PreviewSnapshots<AquariumControl.FeedProfileContainer> = FeedProfileModificationElements_Previews.snapshots
        assertThemeSnapshots(
            for: snapshots,
            platformName: "iOS",
            layout: .fixed(width: 400, height: 800),
            record: recordMode
        )
    }
    
    @MainActor
    func testFeedScheduleRemoveEntryViewSnapshot() throws {
        let snapshots: PreviewSnapshots<AquariumControl.FeedScheduleRemoveEntry_Previews.FeedScheduleRemoveEntryPreviewState> = FeedScheduleRemoveEntry_Previews.snapshots
        assertThemeSnapshots(
            for: snapshots,
            platformName: "iOS",
            layout: .fixed(width: 400, height: 800),
            record: recordMode
        )
    }
    
    @MainActor
    func testFeedProfileModificationViewSnapshot() throws {
        let snapshots: PreviewSnapshots<AquariumControl.FeedProfileModification_Previews.FeedProfileModificationPreviewState> = FeedProfileModification_Previews.snapshots
        assertThemeSnapshots(
            for: snapshots,
            platformName: "iOS",
            layout: .fixed(width: 400, height: 800),
            record: recordMode
        )
    }
    
    @MainActor
    func testFeedProfileChartViewSnapshot() throws {
        let snapshots: PreviewSnapshots<AquariumControl.FeedProfileDisplayData> = FeedProfileChart_Previews.snapshots
        assertThemeSnapshots(
            for: snapshots,
            platformName: "iOS",
            layout: .fixed(width: 400, height: 800),
            record: recordMode
        )
    }
    
    @MainActor
    func testFeedScheduleCreateNewEntryViewSnapshot() throws {
        let snapshots: PreviewSnapshots<AquariumControl.FeedScheduleCreateNewEntry_Previews.PreviewState> = FeedScheduleCreateNewEntry_Previews.snapshots
        assertThemeSnapshots(
            for: snapshots,
            platformName: "iOS",
            layout: .fixed(width: 400, height: 800),
            record: recordMode
        )
    }

    @MainActor
    func testFeedProfileCreateNewEntryViewSnapshot() throws {
        let snapshots: PreviewSnapshots<AquariumControl.FeedProfilesMockData> = FeedProfileCreateNew_Previews.snapshots
        assertThemeSnapshots(
            for: snapshots,
            platformName: "iOS",
            layout: .fixed(width: 400, height: 800),
            record: recordMode
        )
    }

    @MainActor
    func testFeedViewSnapshot() throws {
        let snapshots: PreviewSnapshots<AquariumControl.Feed_Previews.FeedPreviewState> = Feed_Previews.snapshots
        assertThemeSnapshots(
            for: snapshots,
            platformName: "iOS",
            layout: .fixed(width: 400, height: 800),
            record: recordMode
        )
    }

    @MainActor
    func testFeedHistoryViewSnapshot() throws {
        let snapshots: PreviewSnapshots<AquariumControl.FeedHistory_Previews.FeedHistoryPreviewState> = FeedHistory_Previews.snapshots
        assertThemeSnapshots(
            for: snapshots,
            platformName: "iOS",
            layout: .fixed(width: 400, height: 800),
            record: recordMode
        )
    }
}
