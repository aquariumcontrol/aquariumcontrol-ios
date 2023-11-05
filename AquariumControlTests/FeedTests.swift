//
//  FeedTests.swift
//  AquariumControlTests
//
//  Created by Uwe Martin on 05.11.23.
//

import PreviewSnapshotsTesting
import SnapshotTesting
import SwiftUI
import XCTest

@testable import AquariumControl

final class FeedTests: XCTestCase {
    
    override func setUpWithError() throws {
        // Put setup code here. This method is called before the invocation of each test method in the class.
    }
    
    override func tearDownWithError() throws {
        // Put teardown code here. This method is called after the invocation of each test method in the class.
    }
    
    func testFeedScheduleRemoveEntryViewSnapshot() throws {
        FeedScheduleRemoveEntry_Previews.snapshots.assertSnapshots(as: .image(layout: .fixed(width: 400, height: 800)), named: platformName)
    }
    
    func testFeedProfileModificationViewSnapshot() throws {
        FeedProfileModification_Previews.snapshots.assertSnapshots(as: .image(layout: .fixed(width: 400, height: 800)), named: platformName)
    }
    
    func testFeedProfileChartViewSnapshot() throws {
        FeedProfileChart_Previews.snapshots.assertSnapshots(as: .image(layout: .fixed(width: 400, height: 800)), named: platformName)
    }
    
    func testFeedScheduleCreateNewEntryViewSnapshot() throws {
        FeedScheduleCreateNewEntry_Previews.snapshots.assertSnapshots(as: .image(layout: .fixed(width: 400, height: 800)), named: platformName)
    }

    func testFeedProfileCreateNewEntryViewSnapshot() throws {
        FeedProfileCreateNew_Previews.snapshots.assertSnapshots(as: .image(layout: .fixed(width: 400, height: 800)), named: platformName)
    }

    func testFeedViewSnapshot() throws {
        Feed_Previews.snapshots.assertSnapshots(as: .image(layout: .fixed(width: 400, height: 800)), named: platformName)
    }

    func testFeedHistoryViewSnapshot() throws {
        FeedHistory_Previews.snapshots.assertSnapshots(as: .image(layout: .fixed(width: 400, height: 800)), named: platformName)
    }
}

