# iOS App Store / TestFlight Release Process

Release preparation is automated via [`scripts/prepare_release.sh`](scripts/prepare_release.sh).

## Quick Start

Make sure you are on a clean `main` branch in `aquariumcontrol-ios` (and that the sibling `../aquariumcontrol-android` repo is on the desired KMP shared module commit), then run:

```bash
./scripts/prepare_release.sh --version 2.3
```

You can preview everything first without making changes:

```bash
./scripts/prepare_release.sh --version 2.3 --dry-run
```

## What the Script Automates

1. **Pre-flight checks**: Verifies `main` is checked out with a clean working tree and reports the sibling `aquariumcontrol-android` KMP commit.
2. **Version & build bump on `main`**: Updates `MARKETING_VERSION` and `CURRENT_PROJECT_VERSION` for the `AquariumControl` target (Debug & Release) in `AquariumControl.xcodeproj/project.pbxproj`, verifies via `xcodebuild`, and commits the change on `main`.
   - When `--version` changes, `--build` defaults to `1`.
   - When re-uploading the same `--version`, `--build` defaults to `current + 1` (or pass `--build <num>` explicitly).
3. **Release branch**: Creates and checks out `release/YYYYMMDD_NN` (auto-incrementing `_01`, `_02`, ... if needed, or pass `--branch <name>`).
4. **Release archive (no debugger)**: Builds an `arm64` iOS Release archive (`-scheme AquariumControl -configuration Release -destination 'generic/platform=iOS'`) — including the KMP `:shared:embedAndSignAppleFrameworkForXcode` Gradle phase — into `~/Library/Developer/Xcode/Archives/YYYY-MM-DD/`.
5. **Verification & Xcode Organizer**: Verifies the archived version/build and linked frameworks, then opens the `.xcarchive` directly in **Xcode Organizer**.

> **Note on `PreviewSnapshots`**: You no longer need to remove `PreviewSnapshots` from the target before archiving. All `import PreviewSnapshots` blocks in `AquariumControl` are guarded with `#if DEBUG`, and `PreviewSnapshots` has no `XCTest` dependency.

## Final Manual Steps (Distribution)

1. In **Xcode Organizer** (opened automatically by the script), select the new archive and click **Distribute App** → **App Store Connect** → **Upload** (Xcode handles App Store distribution signing automatically).
2. Push `main` and the release branch when ready:
   ```bash
   git push origin main
   git push -u origin release/YYYYMMDD_NN
   ```

## Useful Flags

| Flag | Description |
| --- | --- |
| `-v, --version <ver>` | Marketing version (e.g. `2.3` or `2.3.1`). Prompts interactively if omitted. |
| `-b, --build <num>` | Build number. Defaults to `1` on new version, else `current + 1`. |
| `-n, --branch <name>` | Override the auto-generated `release/YYYYMMDD_NN` branch name. |
| `--skip-archive` | Only bump version on `main` and create/check out the release branch. |
| `--no-open` | Do not open Xcode Organizer after archiving. |
| `--dry-run` | Print planned actions without making any changes. |
