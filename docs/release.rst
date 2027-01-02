=====================
iOS Release Procedure
=====================

Release preparation for ``aquariumcontrol-ios`` is automated via
``scripts/prepare_release.sh``. For full script options and technical details,
see the repository documentation:

* `RELEASE.md <https://github.com/aquariumcontrol/aquariumcontrol-ios/blob/main/RELEASE.md>`_
* `scripts/prepare_release.sh <https://github.com/aquariumcontrol/aquariumcontrol-ios/blob/main/scripts/prepare_release.sh>`_

Manual steps such as editing build configurations, changing the build target,
or removing the ``PreviewSnapshots`` dependency are no longer required.

Prerequisites
=============

#. Ensure your working tree in ``aquariumcontrol-ios`` is clean and checked out
   on ``main``: ``git checkout main && git pull``.
#. Ensure the sibling repository ``../aquariumcontrol-android`` is on the
   desired commit for the shared KMP module
   (``SharedAquariumControl.framework`` — see
   :doc:`/_components/android/shared_kmp`).
#. Ensure Xcode is logged into your Apple Developer account for automatic
   signing:

.. figure:: images/XCode_Login_for_signing.png
   :alt: Login for signing
   :align: center

   Login for signing in Xcode.

Updating Version Information (Info Screen & App Bundle)
=======================================================

The in-app **Info** screen (``AquariumControl/InfoView.swift``) reads the
application version and build number dynamically from the app bundle's
``Info.plist`` at runtime:

* ``CFBundleShortVersionString`` → displayed as the marketing version
* ``CFBundleVersion`` → displayed as the build number

Together, ``InfoView`` formats them as
``Version: <CFBundleShortVersionString> (Build <CFBundleVersion>)``. You do
**not** need to edit ``InfoView.swift`` or any other Swift source file when
bumping the version.

Because the project uses Xcode's auto-generated ``Info.plist``
(``GENERATE_INFOPLIST_FILE = YES``), those keys are populated automatically
from the build settings of the **AquariumControl** app target in
``AquariumControl.xcodeproj/project.pbxproj``:

* ``MARKETING_VERSION`` → sets ``CFBundleShortVersionString``
* ``CURRENT_PROJECT_VERSION`` → sets ``CFBundleVersion``

You can update them in either of two ways:

* **Automated (recommended):** Run ``./scripts/prepare_release.sh --version <ver>``
  (optionally with ``--build <num>``). The script updates both
  ``MARKETING_VERSION`` and ``CURRENT_PROJECT_VERSION`` for the ``Debug`` and
  ``Release`` configurations of the ``AquariumControl`` target, verifies them
  with ``xcodebuild``, and verifies the generated ``Info.plist`` inside the
  final ``.xcarchive``.
* **Manual in Xcode:** Open ``AquariumControl.xcodeproj`` → select the
  **AquariumControl** project in the navigator → select the **AquariumControl**
  target (not ``AquariumControlTests``) → open **General** → **Identity** and
  update **Version** (``MARKETING_VERSION``) and **Build**
  (``CURRENT_PROJECT_VERSION``). Alternatively, set both keys under
  **Build Settings** → **Versioning** for both the ``Debug`` and ``Release``
  configurations.

Prepare and Build the Release Archive
=====================================

From the ``aquariumcontrol-ios`` directory, run the release preparation script
with the target marketing version (for example, ``2.3``). Using a dedicated
release branch is **optional**:

* **Without a release branch (directly on main):**

  .. code-block:: bash

     ./scripts/prepare_release.sh --version 2.3 --no-branch

* **With an optional release branch (release/YYYYMMDD_NN):**

  .. code-block:: bash

     ./scripts/prepare_release.sh --version 2.3

  You can also specify a custom branch name with ``--branch <name>``.

To preview all planned steps without making any changes, run with ``--dry-run``
first:

.. code-block:: bash

   ./scripts/prepare_release.sh --version 2.3 --no-branch --dry-run

The script automatically performs the following steps:

#. Verifies git status on ``main`` and logs the sibling
   ``aquariumcontrol-android`` KMP commit.
#. Updates ``MARKETING_VERSION`` and ``CURRENT_PROJECT_VERSION`` for the
   ``AquariumControl`` target (build defaults to ``1`` on a new version, or
   increments when re-uploading the same version) and commits the version bump
   on ``main``.
#. *(Optional)* Unless ``--no-branch`` is passed, creates and checks out the
   release branch (e.g. ``release/20261205_01``, auto-incrementing the suffix
   if needed).
#. Builds the KMP shared framework and archives the app in ``Release``
   configuration for ``generic/platform=iOS`` (without debugger) into
   ``~/Library/Developer/Xcode/Archives/YYYY-MM-DD/``.
#. Verifies the archived bundle version (``CFBundleShortVersionString`` and
   ``CFBundleVersion``), architecture (``arm64``), and linked frameworks, then
   opens the archive directly in **Xcode Organizer**.

See `RELEASE.md <https://github.com/aquariumcontrol/aquariumcontrol-ios/blob/main/RELEASE.md>`_
for additional flags (``--build``, ``--branch``, ``--no-branch``,
``--skip-archive``, ``--no-open``).

Validate and Distribute in Xcode Organizer
==========================================

Once the script finishes, Xcode Organizer opens automatically with the newly
created archive selected.

Archive Opened in Organizer
---------------------------

.. figure:: images/XCode_After_Build.png
   :alt: Archive opened in Xcode Organizer
   :align: center

   Archive opened in Xcode Organizer.

Validate Build
--------------

Click **Validate App** to verify signing and App Store requirements before
uploading.

.. figure:: images/XCode_Validate_Build.png
   :alt: Validated build
   :align: center

   Validated build.

Distribute App
--------------

Click **Distribute App** → **App Store Connect** → **Upload**.

.. figure:: images/XCode_Distribute_App.png
   :alt: Distribute App
   :align: center

   Distribute App.

Uploading App
-------------

.. figure:: images/XCode_Uploading_App.png
   :alt: Uploading App
   :align: center

   Uploading App.

Uploaded App
------------

.. figure:: images/XCode_Uploaded_App.png
   :alt: Uploaded App
   :align: center

   Uploaded App.

Publish to Production in App Store Connect
==========================================

Uploading from Xcode Organizer only submits the build to App Store Connect — it
does **not** automatically publish it to users. Once Apple finishes processing
the uploaded build:

#. Open `App Store Connect <https://appstoreconnect.apple.com/>`_ and select
   the **AquariumControl** app.
#. Create or open the matching iOS version (e.g. ``2.3``), attach the newly
   uploaded build, fill in release notes ("What's New in This Version"), and
   submit the version for App Store review / push it to production.

Tag and Push the Release
========================

After verifying the archive and upload, create an annotated git tag on the
release commit using the ``v<version>`` convention (for example, ``v2.3``):

.. code-block:: bash

   git tag -a v2.3 -m "Release v2.3"
   git show --stat v2.3

Then push ``main`` and the release tag to GitHub:

.. code-block:: bash

   git push origin main
   git push origin v2.3

If you created an optional release branch, push it as well:

.. code-block:: bash

   git push -u origin release/YYYYMMDD_NN
