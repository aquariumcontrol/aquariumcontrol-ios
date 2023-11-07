//
//  ServerProfileTests.swift
//  AquariumControlTests
//
//  Created by Uwe Martin on 06.11.23.
//

import PreviewSnapshotsTesting
import SnapshotTesting
import SwiftUI
import XCTest

@testable import AquariumControl

final class ServerProfileTests: XCTestCase {
    
    override func setUpWithError() throws {
        // Put setup code here. This method is called before the invocation of each test method in the class.
    }
    
    override func tearDownWithError() throws {
        // Put teardown code here. This method is called after the invocation of each test method in the class.
    }
       
    func testServerProfileSetupViewSnapshot() throws {
        ServerProfileSetup_Previews.snapshots.assertSnapshots(as: .image(layout: .fixed(width: 400, height: 800)), named: platformName)
    }
    
    func testServerProfileSelectionMenuViewSnapshot() throws {
        ServerProfileSelectionMenu_Previews.snapshots.assertSnapshots(as: .image(layout: .fixed(width: 400, height: 800)), named: platformName)
    }

    func testServerProfileEditViewSnapshot() throws {
        ServerProfileEdit_Previews.snapshots.assertSnapshots(as: .image(layout: .fixed(width: 400, height: 800)), named: platformName)
    }
}

