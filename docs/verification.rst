============================
iOS Verification Suite
============================

``aquariumcontrol-ios`` verifies every SwiftUI screen and shared UI component
with automated ``XCTest`` snapshot tests powered by ``PreviewSnapshots`` and
``SnapshotTesting`` (see :doc:`/development/ios_application` for Xcode and
``xcodebuild`` instructions):

* **13 XCTest Suites (41 test methods)** covering all twelve SwiftUI components
  in both **light** and **dark** appearance against reference PNGs tracked in
  Git LFS (``AquariumControlTests/``).
* **Protocol-Driven Isolation** — each test renders deterministic
  ``*MockData`` providers injected via Swift generics and ``@Environment`` so
  snapshots run offline without a live Raspberry Pi controller.
* **Shared Business-Logic & API Verification** — all Ktor REST requests,
  authentication, persistence, and domain sanity checks live inside
  ``SharedAquariumControl.framework`` (:need:`COMP__android__shared_kmp`) and
  are verified by the ``aquariumcontrol-android`` JUnit suite and
  ``make check-android-api``.

Running Snapshot Tests
======================

.. code-block:: bash

   cd aquariumcontrol-ios
   xcodebuild test \
     -project AquariumControl.xcodeproj \
     -scheme "AquariumControl" \
     -destination "platform=iOS Simulator,name=iPhone 16"

Auto-Extracted XCTest Suites
============================

.. needtable::
   :filter: type == 'test_case' and repo == 'aquariumcontrol-ios'
   :columns: id; title; file; result; fully_verifies
   :style: table
