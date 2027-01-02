# iOS App Store / TestFlight Release Process

Release preparation is automated via [`scripts/prepare_release.sh`](scripts/prepare_release.sh).

## Quick Start

Make sure you are on a clean `main` branch in `aquariumcontrol-ios` (and that the sibling `../aquariumcontrol-android` repo is on the desired KMP shared module commit), then run:

```bash
# Release directly from main (without creating a release branch)
./scripts/prepare_release.sh --version 2.3 --no-branch

# Or with an optional release branch (release/YYYYMMDD_NN)
./scripts/prepare_release.sh --version 2.3
```

You can preview everything first without making changes:

```bash
./scripts/prepare_release.sh --version 2.3 --no-branch --dry-run
```

## Version Information (Info Screen & App Bundle)

`AquariumControl/InfoView.swift` reads `CFBundleShortVersionString` and `CFBundleVersion` dynamically from `Bundle.main.infoDictionary` and displays `Version: <version> (Build <build>)`. No Swift source edit is required.

Because `GENERATE_INFOPLIST_FILE = YES`, those keys come from `MARKETING_VERSION` and `CURRENT_PROJECT_VERSION` of the **AquariumControl** target in `AquariumControl.xcodeproj/project.pbxproj` (also editable in Xcode under **AquariumControl project → AquariumControl target → General → Identity → Version / Build**, or **Build Settings → Versioning** for both `Debug` and `Release`).

## What the Script Automates

1. **Pre-flight checks**: Verifies `main` is checked out with a clean working tree and reports the sibling `aquariumcontrol-android` KMP commit.
2. **Version & build bump on `main`**: Updates `MARKETING_VERSION` and `CURRENT_PROJECT_VERSION` for the `AquariumControl` target (Debug & Release) in `AquariumControl.xcodeproj/project.pbxproj`, verifies via `xcodebuild`, and commits the change on `main`.
   - When `--version` changes, `--build` defaults to `1`.
   - When re-uploading the same `--version`, `--build` defaults to `current + 1` (or pass `--build <num>` explicitly).
3. **Optional release branch**: Unless `--no-branch` is passed, creates and checks out `release/YYYYMMDD_NN` (auto-incrementing `_01`, `_02`, ... if needed, or pass `--branch <name>`).
4. **Release archive (no debugger)**: Builds an `arm64` iOS Release archive (`-scheme AquariumControl -configuration Release -destination 'generic/platform=iOS'`) — including the KMP `:shared:embedAndSignAppleFrameworkForXcode` Gradle phase — into `~/Library/Developer/Xcode/Archives/YYYY-MM-DD/`.
5. **Verification & Xcode Organizer**: Verifies the archived version/build and linked frameworks, then opens the `.xcarchive` directly in **Xcode Organizer**.

> **Note on `PreviewSnapshots`**: You no longer need to remove `PreviewSnapshots` from the target before archiving. All `import PreviewSnapshots` blocks in `AquariumControl` are guarded with `#if DEBUG`, and `PreviewSnapshots` has no `XCTest` dependency.

## Final Manual Steps (Distribution, Production Release, Tagging & Pushing)

1. In **Xcode Organizer** (opened automatically by the script), select the new archive and click **Distribute App** → **App Store Connect** → **Upload** (Xcode handles App Store distribution signing automatically).
2. **Push to Production in App Store Connect**: Uploading only transfers the build; once processing completes, open [App Store Connect](https://appstoreconnect.apple.com/), select **AquariumControl**, attach the uploaded build to the release version, add release notes, and submit/push the release to production.
3. Create an annotated git tag on the release commit and push `main` and the tag:
   ```bash
   git tag -a v2.3 -m "Release v2.3"
   git push origin main
   git push origin v2.3
   ```
4. If you created an optional release branch, push it as well:
   ```bash
   git push -u origin release/YYYYMMDD_NN
   ```

## Useful Flags

| Flag | Description |
| --- | --- |
| `-v, --version <ver>` | Marketing version (e.g. `2.3` or `2.3.1`). Prompts interactively if omitted. |
| `-b, --build <num>` | Build number. Defaults to `1` on new version, else `current + 1`. |
| `-n, --branch <name>` | Override the auto-generated `release/YYYYMMDD_NN` branch name. |
| `--no-branch` | Skip creating a release branch and archive directly from `main`. |
| `--skip-archive` | Only bump version on `main` (and create/check out the release branch unless `--no-branch`). |
| `--no-open` | Do not open Xcode Organizer after archiving. |
| `--dry-run` | Print planned actions without making any changes. |
