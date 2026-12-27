//
//  VentilationTests.swift
//  AquariumControlTests
//
//  Created by Uwe Martin on 31.12.24.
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

/// Snapshot-tests Ventilation SwiftUI screens (VentilationView and VentilationControlView threshold editor) in light and dark mode against reference PNG baselines.
// [utest->SW_REQ__ios__ui_ventilation_manager]
final class VentilationTests: XCTestCase {
    // Set this to true temporarily to renew references
    let recordMode = false
    
    @MainActor
    func testVentilationControlViewSnapshot() throws {
        let snapshots: PreviewSnapshots<AquariumControl.VentilationControlMockData> = VentilationControl_Previews.snapshots
        assertThemeSnapshots(
            for: snapshots,
            platformName: "iOS",
            layout: .fixed(width: 400, height: 800),
            record: recordMode
        )
    }

    @MainActor
    func testVentilationViewSnapshot() throws {
        let snapshots: PreviewSnapshots<AquariumControl.Ventilation_Previews.VentilationPreviewState> = Ventilation_Previews.snapshots
        assertThemeSnapshots(
            for: snapshots,
            platformName: "iOS",
            layout: .fixed(width: 400, height: 800),
            record: recordMode
        )
    }
}
