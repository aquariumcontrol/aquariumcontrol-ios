//
//  AquariumControlTests.swift
//  AquariumControlTests
//
//  Created by Uwe Martin on 04.11.23.
//

import PreviewSnapshotsTesting
import SnapshotTesting
import SwiftUI
import XCTest

@testable import AquariumControl

final class ScheduleTests: XCTestCase {

    override func setUpWithError() throws {
        // Put setup code here. This method is called before the invocation of each test method in the class.
    }

    override func tearDownWithError() throws {
        // Put teardown code here. This method is called after the invocation of each test method in the class.
    }

    func testScheduleViewSnapshot() throws {
        // This is an example of a functional test case.
        // Use XCTAssert and related functions to verify your tests produce the correct results.
        // Any test you write for XCTest can be annotated as throws and async.
        // Mark your test throws to produce an unexpected failure when your test encounters an uncaught error.
        // Mark your test async to allow awaiting for asynchronous code to complete. Check the results with assertions afterwards.
        Schedule_Previews.snapshots.assertSnapshots(as: .testStrategy(), named: platformName)
    }
}

#if os(iOS)
let platformName = "iOS"

extension Snapshotting where Value: SwiftUI.View, Format == UIImage {
    /// Shared image test strategy
    static func testStrategy(userInterfaceStyle: UIUserInterfaceStyle = .light) -> Self {
        let traits = UITraitCollection(traitsFrom: [
            UITraitCollection(displayScale: 1),
            UITraitCollection(userInterfaceStyle: userInterfaceStyle),
        ])
        
        return .image(
            layout: .fixed(width: 800, height: 1200),
            traits: traits
        )
    }
}
#elseif os(macOS)
let platformName = "macOS"

extension Snapshotting where Value: SwiftUI.View, Format == NSImage {
    /// Shared image test strategy
    static func testStrategy(userInterfaceStyle: UserInterfaceStyle = .light) -> Self {
        let snapshotting = Snapshotting<NSView, NSImage>.image(size: .init(width: 400, height: 400)).pullback { (view: Value) in
            let view = NSHostingView(rootView: view.environment(\.colorScheme, userInterfaceStyle.colorScheme))
            view.wantsLayer = true
            view.layer?.backgroundColor = NSColor.windowBackgroundColor.cgColor
            return view
        }
        
        return Snapshotting(
            pathExtension: snapshotting.pathExtension,
            diffing: snapshotting.diffing,
            asyncSnapshot: { view in
                Async { callback in
                    userInterfaceStyle.appearance.performAsCurrentDrawingAppearance {
                        snapshotting.snapshot(view).run(callback)
                    }
                }
            }
        )
    }
}

enum UserInterfaceStyle {
    case light, dark
    
    var colorScheme: ColorScheme {
        switch self {
        case .light: return .light
        case .dark: return .dark
        }
    }
    
    var appearance: NSAppearance {
        switch self {
        case .light: return NSAppearance(named: .aqua)!
        case .dark: return NSAppearance(named: .darkAqua)!
        }
    }
}
#endif
