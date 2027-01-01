#!/usr/bin/env bash

# SPDX-License-Identifier: MIT
# Copyright (c) 2026 Uwe Martin
#
# Permission is hereby granted, free of charge, to any person obtaining a copy
# of this software and associated documentation files (the "Software"), to deal
# in the Software without restriction, including without limitation the rights
# to use, copy, modify, merge, publish, distribute, sublicense, and/or sell
# copies of the Software, and to permit persons to whom the Software is
# furnished to do so, subject to the following conditions:
#
# The above copyright notice and this permission notice shall be included in all
# copies or substantial portions of the Software.
#
# THE SOFTWARE IS PROVIDED "AS IS", WITHOUT WARRANTY OF ANY KIND, EXPRESS OR
# IMPLIED, INCLUDING BUT NOT LIMITED TO THE WARRANTIES OF MERCHANTABILITY,
# FITNESS FOR A PARTICULAR PURPOSE AND NONINFRINGEMENT. IN NO EVENT SHALL THE
# AUTHORS OR COPYRIGHT HOLDERS BE LIABLE FOR ANY CLAIM, DAMAGES OR OTHER
# LIABILITY, WHETHER IN AN ACTION OF CONTRACT, TORT OR OTHERWISE, ARISING FROM,
# OUT OF OR IN CONNECTION WITH THE SOFTWARE OR THE USE OR OTHER DEALINGS IN THE
# SOFTWARE.

#
# Automate iOS App Store / TestFlight release preparation for AquariumControl:
#   1. Verify clean git state on `main` (and sibling KMP `aquariumcontrol-android` repo)
#   2. Update MARKETING_VERSION and CURRENT_PROJECT_VERSION for the AquariumControl target
#   3. Commit the version bump on `main`
#   4. Create and check out the release branch (default: release/YYYYMMDD_NN)
#   5. Build a Release iOS archive (without debugger) into Xcode's standard Archives folder
#   6. Verify the archive metadata & binary, then open Xcode Organizer for distribution
#
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
REPO_ROOT="$(cd "$SCRIPT_DIR/.." && pwd)"

PROJECT_FILE="$REPO_ROOT/AquariumControl.xcodeproj"
PBXPROJ_FILE="$PROJECT_FILE/project.pbxproj"
TARGET_NAME="AquariumControl"
SCHEME_NAME="AquariumControl"
MAIN_BRANCH="main"
KMP_ANDROID_DIR="$(cd "$REPO_ROOT/.." && pwd)/aquariumcontrol-android"

NEW_VERSION=""
NEW_BUILD=""
RELEASE_BRANCH=""
NO_BRANCH=0
SKIP_ARCHIVE=0
NO_OPEN=0
DRY_RUN=0

usage() {
    cat <<EOF
Usage: $(basename "$0") [options]

Automate iOS release preparation for AquariumControl (version bump on main,
optional release branch creation, Release archive build, and opening Xcode Organizer).

Options:
  -v, --version <ver>     Marketing version (MARKETING_VERSION), e.g. 2.3 or 2.3.1
                          If omitted in an interactive terminal, you will be prompted.
  -b, --build <num>       Build number (CURRENT_PROJECT_VERSION), e.g. 1
                          Defaults to 1 when version changes, or current+1 otherwise.
  -n, --branch <name>     Release branch name (default: release/YYYYMMDD_NN)
  --no-branch             Skip creating a release branch and stay on main
  --skip-archive          Only bump version on main (and create release branch unless --no-branch)
  --no-open               Do not open Xcode Organizer after archiving
  --dry-run               Show planned steps without modifying files, git, or archiving
  -h, --help              Show this help message

Examples:
  $(basename "$0") --version 2.3 --no-branch
  $(basename "$0") --version 2.3
  $(basename "$0") --version 2.3 --build 2
  $(basename "$0") --version 2.3 --dry-run
EOF
}

log()  { printf "\n==> %s\n" "$*"; }
info() { printf "    %s\n" "$*"; }
warn() { printf "⚠️  %s\n" "$*" >&2; }
die()  { printf "❌ Error: %s\n" "$*" >&2; exit 1; }

while [[ $# -gt 0 ]]; do
    case "$1" in
        -v|--version)
            [[ $# -ge 2 ]] || die "Missing value for $1"
            NEW_VERSION="$2"
            shift 2
            ;;
        -b|--build)
            [[ $# -ge 2 ]] || die "Missing value for $1"
            NEW_BUILD="$2"
            shift 2
            ;;
        -n|--branch)
            [[ $# -ge 2 ]] || die "Missing value for $1"
            RELEASE_BRANCH="$2"
            shift 2
            ;;
        --no-branch)
            NO_BRANCH=1
            shift
            ;;
        --skip-archive)
            SKIP_ARCHIVE=1
            shift
            ;;
        --no-open)
            NO_OPEN=1
            shift
            ;;
        --dry-run)
            DRY_RUN=1
            shift
            ;;
        -h|--help)
            usage
            exit 0
            ;;
        *)
            die "Unknown option: $1 (use --help for usage)"
            ;;
    esac
done

# Helper: read or update MARKETING_VERSION and CURRENT_PROJECT_VERSION for ONLY AquariumControl target.
pbxproj_versions() {
    local mode="$1" # "read" or "write"
    local ver="${2:-}"
    local bld="${3:-}"
    python3 - "$PBXPROJ_FILE" "$TARGET_NAME" "$mode" "$ver" "$bld" <<'PY'
import re
import sys

pbxproj_path, target_name, mode, new_ver, new_bld = sys.argv[1:6]

with open(pbxproj_path, "r", encoding="utf-8") as f:
    text = f.read()

# 1. Locate PBXNativeTarget for target_name and extract its buildConfigurationList UUID
target_pattern = re.compile(
    r"^\t\t([A-F0-9]{24})\s*(?:/\*[^*\n]*\*/)?\s*=\s*\{\n"
    r"\t\t\tisa\s*=\s*PBXNativeTarget;(.*?)\n\t\t\};",
    re.DOTALL | re.MULTILINE,
)
target_match = None
for m in target_pattern.finditer(text):
    if re.search(r'\bname\s*=\s*"?' + re.escape(target_name) + r'"?;', m.group(2)):
        target_match = m
        break

if not target_match:
    sys.exit(f"Could not find PBXNativeTarget '{target_name}' in {pbxproj_path}")

cfg_list_match = re.search(r"buildConfigurationList\s*=\s*([A-F0-9]{24})\b", target_match.group(2))
if not cfg_list_match:
    sys.exit(f"Could not find buildConfigurationList for target '{target_name}'")
cfg_list_id = cfg_list_match.group(1)

# 2. Locate XCConfigurationList and extract buildConfigurations UUIDs
list_pattern = re.compile(
    r"^\t\t" + re.escape(cfg_list_id) + r"\s*(?:/\*[^*\n]*\*/)?\s*=\s*\{\n"
    r"\t\t\tisa\s*=\s*XCConfigurationList;(.*?)\n\t\t\};",
    re.DOTALL | re.MULTILINE,
)
list_match = list_pattern.search(text)
if not list_match:
    sys.exit(f"Could not find XCConfigurationList {cfg_list_id}")

cfgs_block = re.search(r"buildConfigurations\s*=\s*\((.*?)\);", list_match.group(1), re.DOTALL)
if not cfgs_block:
    sys.exit(f"Could not parse buildConfigurations in {cfg_list_id}")

cfg_ids = re.findall(r"([A-F0-9]{24})\b", cfgs_block.group(1))
if not cfg_ids:
    sys.exit(f"No build configuration UUIDs found in {cfg_list_id}")

# 3. Inspect or update each XCBuildConfiguration belonging to target_name
found_versions = {}
updated_text = text

for cfg_id in cfg_ids:
    cfg_pattern = re.compile(
        r"(^\t\t" + re.escape(cfg_id) + r"\s*(?:/\*[^*\n]*\*/)?\s*=\s*\{\n"
        r"\t\t\tisa\s*=\s*XCBuildConfiguration;.*?\n\t\t\};)",
        re.DOTALL | re.MULTILINE,
    )
    cfg_match = cfg_pattern.search(updated_text)
    if not cfg_match:
        sys.exit(f"Could not find XCBuildConfiguration {cfg_id}")

    block = cfg_match.group(1)
    name_m = re.search(r'\bname\s*=\s*"?([^";]+)"?;', block)
    cfg_name = name_m.group(1).strip() if name_m else cfg_id

    mv_m = re.search(r"\bMARKETING_VERSION\s*=\s*([^;]+);", block)
    cv_m = re.search(r"\bCURRENT_PROJECT_VERSION\s*=\s*([^;]+);", block)
    if not mv_m or not cv_m:
        sys.exit(f"Missing MARKETING_VERSION or CURRENT_PROJECT_VERSION in {target_name} ({cfg_name})")

    found_versions[cfg_name] = (mv_m.group(1).strip().strip('"'), cv_m.group(1).strip().strip('"'))

    if mode == "write":
        new_block = re.sub(
            r"(\bMARKETING_VERSION\s*=\s*)[^;]+(;)",
            rf"\g<1>{new_ver}\g<2>",
            block,
            count=1,
        )
        new_block = re.sub(
            r"(\bCURRENT_PROJECT_VERSION\s*=\s*)[^;]+(;)",
            rf"\g<1>{new_bld}\g<2>",
            new_block,
            count=1,
        )
        updated_text = updated_text[:cfg_match.start(1)] + new_block + updated_text[cfg_match.end(1):]

if mode == "read":
    ref = found_versions.get("Release") or next(iter(found_versions.values()))
    print(f"{ref[0]} {ref[1]}")
elif mode == "write":
    with open(pbxproj_path, "w", encoding="utf-8") as f:
        f.write(updated_text)
    print(f"Updated {', '.join(sorted(found_versions.keys()))} configurations to {new_ver} ({new_bld})")
else:
    sys.exit(f"Unknown mode: {mode}")
PY
}

next_release_branch() {
    local today
    today="$(date +%Y%m%d)"
    local seq=1
    while true; do
        local candidate
        candidate="$(printf "release/%s_%02d" "$today" "$seq")"
        if ! git -C "$REPO_ROOT" show-ref --verify --quiet "refs/heads/$candidate" \
           && ! git -C "$REPO_ROOT" show-ref --verify --quiet "refs/remotes/origin/$candidate"; then
            printf "%s\n" "$candidate"
            return 0
        fi
        seq=$((seq + 1))
    done
}

# --- Pre-flight checks ---
log "Running pre-flight checks"

command -v git >/dev/null 2>&1 || die "git is not installed"
command -v python3 >/dev/null 2>&1 || die "python3 is not installed"
command -v xcodebuild >/dev/null 2>&1 || die "xcodebuild is not installed"
[[ -f "$PBXPROJ_FILE" ]] || die "Xcode project not found at $PBXPROJ_FILE"

CURRENT_BRANCH="$(git -C "$REPO_ROOT" rev-parse --abbrev-ref HEAD)"
[[ "$CURRENT_BRANCH" == "$MAIN_BRANCH" ]] || die "Must be on '$MAIN_BRANCH' branch (currently on '$CURRENT_BRANCH')."

if [[ -n "$(git -C "$REPO_ROOT" status --porcelain)" ]]; then
    die "Working tree in '$REPO_ROOT' is not clean. Commit or stash your changes first."
fi

read -r CURRENT_VERSION CURRENT_BUILD <<<"$(pbxproj_versions read)"
info "Repository:      $REPO_ROOT"
info "Current branch:  $CURRENT_BRANCH ($(git -C "$REPO_ROOT" rev-parse --short HEAD))"
info "Current version: $CURRENT_VERSION (build $CURRENT_BUILD)"

if [[ "$SKIP_ARCHIVE" -eq 0 ]]; then
    [[ -x "$KMP_ANDROID_DIR/gradlew" ]] || die "Sibling KMP repo gradlew not found at $KMP_ANDROID_DIR/gradlew"
    KMP_BRANCH="$(git -C "$KMP_ANDROID_DIR" rev-parse --abbrev-ref HEAD 2>/dev/null || echo 'unknown')"
    KMP_COMMIT="$(git -C "$KMP_ANDROID_DIR" rev-parse --short HEAD 2>/dev/null || echo 'unknown')"
    info "KMP shared repo: $KMP_ANDROID_DIR ($KMP_BRANCH @ $KMP_COMMIT)"
    if [[ -n "$(git -C "$KMP_ANDROID_DIR" status --porcelain 2>/dev/null || true)" ]]; then
        warn "Sibling repo '$KMP_ANDROID_DIR' has uncommitted changes that will be bundled into SharedAquariumControl.framework."
    fi
fi

# --- Resolve version, build, and release branch ---
INTERACTIVE_PROMPT=0
if [[ -z "$NEW_VERSION" ]]; then
    if [[ -t 0 ]]; then
        INTERACTIVE_PROMPT=1
        read -r -p "Marketing version (current: $CURRENT_VERSION): " NEW_VERSION
        NEW_VERSION="${NEW_VERSION:-$CURRENT_VERSION}"
    else
        die "No --version provided and stdin is not interactive. Use --version <ver>."
    fi
fi

if [[ -z "$NEW_BUILD" ]]; then
    if [[ "$NEW_VERSION" != "$CURRENT_VERSION" ]]; then
        DEFAULT_BUILD="1"
    elif [[ "$CURRENT_BUILD" =~ ^[0-9]+$ ]]; then
        DEFAULT_BUILD="$((CURRENT_BUILD + 1))"
    else
        DEFAULT_BUILD="1"
    fi

    if [[ "$INTERACTIVE_PROMPT" -eq 1 ]]; then
        read -r -p "Build number [default: $DEFAULT_BUILD]: " NEW_BUILD
        NEW_BUILD="${NEW_BUILD:-$DEFAULT_BUILD}"
    else
        NEW_BUILD="$DEFAULT_BUILD"
    fi
fi

[[ "$NEW_VERSION" =~ ^[0-9]+(\.[0-9]+){1,2}$ ]] || die "Invalid version '$NEW_VERSION' (expected e.g. 2.3 or 2.3.1)"
[[ "$NEW_BUILD" =~ ^[0-9]+$ ]] || die "Invalid build number '$NEW_BUILD' (expected positive integer)"

if [[ "$NO_BRANCH" -eq 1 && -n "$RELEASE_BRANCH" ]]; then
    die "Cannot combine --no-branch and --branch."
fi

if [[ "$NO_BRANCH" -eq 0 ]]; then
    if [[ -z "$RELEASE_BRANCH" ]]; then
        RELEASE_BRANCH="$(next_release_branch)"
    fi

    if git -C "$REPO_ROOT" show-ref --verify --quiet "refs/heads/$RELEASE_BRANCH"; then
        die "Local branch '$RELEASE_BRANCH' already exists."
    fi
    if git -C "$REPO_ROOT" show-ref --verify --quiet "refs/remotes/origin/$RELEASE_BRANCH"; then
        die "Remote branch 'origin/$RELEASE_BRANCH' already exists."
    fi
fi

# Prepare standard Xcode Archives destination path
ARCHIVE_DATE_DIR="$HOME/Library/Developer/Xcode/Archives/$(date +%Y-%m-%d)"
ARCHIVE_BASE_NAME="AquariumControl $(date '+%Y-%m-%d, %H.%M')"
ARCHIVE_PATH="$ARCHIVE_DATE_DIR/$ARCHIVE_BASE_NAME.xcarchive"
if [[ -e "$ARCHIVE_PATH" ]]; then
    idx=2
    while [[ -e "$ARCHIVE_DATE_DIR/$ARCHIVE_BASE_NAME $idx.xcarchive" ]]; do
        idx=$((idx + 1))
    done
    ARCHIVE_PATH="$ARCHIVE_DATE_DIR/$ARCHIVE_BASE_NAME $idx.xcarchive"
fi

log "Release plan"
info "Version:        $CURRENT_VERSION ($CURRENT_BUILD) -> $NEW_VERSION ($NEW_BUILD)"
info "Commit on:      $MAIN_BRANCH"
if [[ "$NO_BRANCH" -eq 0 ]]; then
    info "Release branch: $RELEASE_BRANCH"
else
    info "Release branch: skipped (--no-branch; staying on $MAIN_BRANCH)"
fi
if [[ "$SKIP_ARCHIVE" -eq 0 ]]; then
    info "Scheme/Config:  $SCHEME_NAME / Release (generic/platform=iOS)"
    info "Archive path:   $ARCHIVE_PATH"
else
    info "Archive:        skipped (--skip-archive)"
fi

if [[ "$DRY_RUN" -eq 1 ]]; then
    log "Dry run complete — no changes were made."
    exit 0
fi

# --- Step 1: Bump version & build on main ---
log "Updating version to $NEW_VERSION (build $NEW_BUILD) on '$MAIN_BRANCH'"
pbxproj_versions write "$NEW_VERSION" "$NEW_BUILD"

# Verify via xcodebuild that Release build settings reflect the new version
BUILD_SETTINGS="$(xcodebuild -showBuildSettings -project "$PROJECT_FILE" -target "$TARGET_NAME" -configuration Release 2>/dev/null)"
ACTUAL_VER="$(awk -F' = ' '/^[[:space:]]*MARKETING_VERSION = / {print $2; exit}' <<<"$BUILD_SETTINGS")"
ACTUAL_BLD="$(awk -F' = ' '/^[[:space:]]*CURRENT_PROJECT_VERSION = / {print $2; exit}' <<<"$BUILD_SETTINGS")"
[[ "$ACTUAL_VER" == "$NEW_VERSION" && "$ACTUAL_BLD" == "$NEW_BUILD" ]] \
    || die "Verification failed: xcodebuild reports MARKETING_VERSION='$ACTUAL_VER', CURRENT_PROJECT_VERSION='$ACTUAL_BLD'"
info "Verified via xcodebuild: MARKETING_VERSION=$ACTUAL_VER, CURRENT_PROJECT_VERSION=$ACTUAL_BLD"

if [[ -n "$(git -C "$REPO_ROOT" status --porcelain -- AquariumControl.xcodeproj/project.pbxproj)" ]]; then
    git -C "$REPO_ROOT" add AquariumControl.xcodeproj/project.pbxproj
    git -C "$REPO_ROOT" commit -m "Bump version to $NEW_VERSION ($NEW_BUILD)"
else
    info "Version was already $NEW_VERSION ($NEW_BUILD) on '$MAIN_BRANCH'; skipping version commit."
fi

# --- Step 2: Optionally create and check out release branch ---
if [[ "$NO_BRANCH" -eq 0 ]]; then
    log "Creating and checking out branch '$RELEASE_BRANCH'"
    git -C "$REPO_ROOT" checkout -b "$RELEASE_BRANCH"
else
    log "Skipping release branch creation (--no-branch; staying on '$MAIN_BRANCH')"
fi

if [[ "$SKIP_ARCHIVE" -eq 1 ]]; then
    log "Done (--skip-archive)."
    if [[ "$NO_BRANCH" -eq 0 ]]; then
        info "Next: run xcodebuild archive or archive from Xcode, tag v$NEW_VERSION, and push '$MAIN_BRANCH' & '$RELEASE_BRANCH'."
    else
        info "Next: run xcodebuild archive or archive from Xcode, tag v$NEW_VERSION, and push '$MAIN_BRANCH'."
    fi
    exit 0
fi

# --- Step 3: Build Release archive (no debugger) ---
mkdir -p "$ARCHIVE_DATE_DIR"
LOG_FILE="/tmp/aquariumcontrol-archive-$(date +%Y%m%d-%H%M%S).log"

log "Archiving '$SCHEME_NAME' (Release, generic/platform=iOS)..."
info "Full build log: $LOG_FILE"

set +e
xcodebuild archive \
    -project "$PROJECT_FILE" \
    -scheme "$SCHEME_NAME" \
    -configuration Release \
    -destination 'generic/platform=iOS' \
    -archivePath "$ARCHIVE_PATH" \
    -allowProvisioningUpdates \
    2>&1 | tee "$LOG_FILE" | awk '
        /^> Task / || /^BUILD / || /^Resolve Package Graph/ || /^\*\* ARCHIVE / || /error:/ {
            print "    " $0; fflush();
        }
    '
BUILD_STATUS="${PIPESTATUS[0]}"
set -e

if [[ "$BUILD_STATUS" -ne 0 ]]; then
    printf "\n❌ Archive failed (exit code %d). Last 50 lines of %s:\n\n" "$BUILD_STATUS" "$LOG_FILE" >&2
    tail -n 50 "$LOG_FILE" >&2
    exit "$BUILD_STATUS"
fi

# --- Step 4: Verify archive ---
log "Verifying archive"
APP_BUNDLE="$ARCHIVE_PATH/Products/Applications/AquariumControl.app"
APP_PLIST="$APP_BUNDLE/Info.plist"
APP_BINARY="$APP_BUNDLE/AquariumControl"

[[ -f "$APP_PLIST" ]] || die "Expected app Info.plist not found at $APP_PLIST"

ARCHIVED_VER="$(/usr/libexec/PlistBuddy -c 'Print :CFBundleShortVersionString' "$APP_PLIST")"
ARCHIVED_BLD="$(/usr/libexec/PlistBuddy -c 'Print :CFBundleVersion' "$APP_PLIST")"
ARCHIVED_ARCHS="$(lipo -archs "$APP_BINARY")"

info "Archive path:    $ARCHIVE_PATH"
info "Bundle version:  $ARCHIVED_VER (build $ARCHIVED_BLD)"
info "Architectures:   $ARCHIVED_ARCHS"

[[ "$ARCHIVED_VER" == "$NEW_VERSION" && "$ARCHIVED_BLD" == "$NEW_BUILD" ]] \
    || die "Archive version mismatch: expected $NEW_VERSION ($NEW_BUILD), got $ARCHIVED_VER ($ARCHIVED_BLD)"

if otool -L "$APP_BINARY" | grep -qiE "XCTest|SnapshotTesting|PreviewSnapshotsTesting"; then
    die "Archive binary unexpectedly links a test framework! Check otool -L $APP_BINARY"
fi
info "Linked frameworks check passed (no test frameworks linked)."

# --- Step 5: Open Xcode Organizer ---
if [[ "$NO_OPEN" -eq 0 ]]; then
    log "Opening archive in Xcode Organizer"
    open "$ARCHIVE_PATH"
fi

log "Release preparation complete!"
cat <<EOF
Next steps:
  1. In Xcode Organizer, select 'AquariumControl $NEW_VERSION ($NEW_BUILD)'
     and click 'Distribute App' -> 'App Store Connect' -> 'Upload'.
  2. Tag the release commit and push when ready:
       git tag -a v$NEW_VERSION -m "Release v$NEW_VERSION"
       git push origin $MAIN_BRANCH
       git push origin v$NEW_VERSION
EOF
if [[ "$NO_BRANCH" -eq 0 ]]; then
    printf "       git push -u origin %s\n" "$RELEASE_BRANCH"
fi
