======================
iOS Verification Suite
======================

Component Test Plan for :need:`MOD__ios` (``aquariumcontrol-ios``). For the
system-wide verification strategy, see :doc:`/system/test_plan`.

Scope & Test Levels
===================

``aquariumcontrol-ios`` splits verification cleanly across the native SwiftUI
presentation layer and the shared Kotlin Multiplatform layer:

#. **SwiftUI Snapshot Tests** (13 ``XCTest`` suites, 41 test methods): Verify
   all twelve SwiftUI components in both **light** and **dark** appearance
   against reference PNG baselines under ``AquariumControlTests/``.
#. **Shared Business-Logic & API Verification** (delegated to ``:shared``): All
   Ktor REST requests, Basic Auth handling, Room persistence, and thermal
   sanity checks reside in ``SharedAquariumControl.framework``
   (:need:`COMP__android__shared_kmp`) and are verified by the
   ``aquariumcontrol-android`` JUnit suite and ``make check-android-api``
   (:doc:`/_components/android/verification`).

Test Methodologies & Tools
==========================

* **Protocol-Driven Isolation:** Every SwiftUI feature view is generic over a
  ``*DataProvider`` protocol, allowing deterministic ``*MockData`` providers to
  be injected via Swift generics and ``@Environment`` so tests run completely
  offline without a live Raspberry Pi controller.
* **Visual Snapshot Regression:** Built on ``XCTest``, ``PreviewSnapshots``,
  and ``SnapshotTesting``, comparing rendered iOS Simulator frames pixel-for-pixel
  against reference PNGs stored in **Git LFS**.
* **Traceability Annotation:** Each ``XCTest`` suite carries
  ``// [utest->SW_REQ__ios__*]`` annotations extracted automatically into
  :doc:`generated_traces`.

Test Environment & Execution
============================

Prerequisites: macOS with Xcode, an iOS Simulator runtime, Git LFS checked out
(``git lfs pull``), and the sibling ``../aquariumcontrol-android`` repository
present in the workspace (:doc:`/development/repositories`).

Run the full iOS test suite from the command line (Xcode automatically builds
and embeds ``SharedAquariumControl.framework`` via the
``:shared:embedAndSignAppleFrameworkForXcode`` build phase):

.. code-block:: bash

   cd aquariumcontrol-ios
   xcodebuild test \
     -project AquariumControl.xcodeproj \
     -scheme "AquariumControl" \
     -destination "platform=iOS Simulator,name=iPhone 17,OS=27.2" \
     -parallel-testing-enabled NO

Quality Gates & Known Limitations
=================================

* **Release gate:** All 13 ``XCTest`` snapshot suites must pass on the target
  iOS Simulator before running ``scripts/prepare_release.sh`` (:doc:`release`),
  which also verifies bundle version, ``arm64`` architecture, and embedded
  frameworks in the release archive.
* **Known limitations:**

  * Snapshot reference PNGs are simulator- and OS-version-sensitive (current
    baselines target ``iPhone 17, OS=27.2``); after upgrading Xcode or iOS
    Simulator runtimes, regenerate baselines in one pass with
    ``TEST_RUNNER_SNAPSHOT_RECORD=1`` and commit the updated PNGs via Git LFS.
  * iOS tests require macOS/Xcode and are therefore executed locally rather
    than in the Linux-based ``aquariumcontrol-doc`` CI runner.

Traceable Test Cases
====================

.. needtable::
   :filter: type == 'test_case' and repo == 'aquariumcontrol-ios'
   :columns: id; title; file; result; fully_verifies
   :style: table
