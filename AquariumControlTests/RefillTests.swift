//
//  BallingTests.swift
//  AquariumControlTests
//
//  Created by Uwe Martin on 06.11.23.
//

import PreviewSnapshotsTesting
import SnapshotTesting
import SwiftUI
import XCTest

@testable import AquariumControl

final class RefillTests: XCTestCase {
    
    override func setUpWithError() throws {
        // Put setup code here. This method is called before the invocation of each test method in the class.
    }
    
    override func tearDownWithError() throws {
        // Put teardown code here. This method is called after the invocation of each test method in the class.
    }
       
    func testRefillHistoryViewSnapshot() throws {
        BallingHistory_Previews.snapshots.assertSnapshots(as: .image(layout: .fixed(width: 400, height: 800)), named: platformName)
    }
    
    func testRefillViewSnapshot() throws {
        Balling_Previews.snapshots.assertSnapshots(as: .image(layout: .fixed(width: 400, height: 800)), named: platformName)
    }
}

