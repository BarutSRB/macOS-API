# macOS 27.0 Native Private APIs Backup

- **System OS Version**: macOS 27.0
- **Build Version**: 26A428
- **Kernel / Architecture**: Darwin arm64e
- **Target Location**: `/Users/barut/Desktop/macos27`
- **Source**: 
  - macOS 27.0 SDK (`MacOSX27.0.sdk/System/Library/PrivateFrameworks`)
  - Live Host System (`/System/Library/PrivateFrameworks/SkyLight.framework`)
  - Active Host `dyld_shared_cache_arm64e`

---

## Directory Structure

- **`System/Library/PrivateFrameworks/`** (or top-level symlink **`PrivateFrameworks/`**):
  - Contains **2,449 private frameworks** from macOS 27.0.
  - Includes `SkyLight.framework`, `WindowManager.framework`, all `Accessibility*` private frameworks, and more.
  - Contains `.tbd` symbol stubs, Swift interface definitions, and headers.
  - `SkyLight.framework` includes both the `.tbd` API definitions and live system resources (WindowServer components, plists, and metallibs).

- **`System/Library/Frameworks/`** (or top-level symlink **`Frameworks/`**):
  - Contains `CoreDisplay.framework` and interface definitions.

- **`Symbols/`**:
  - `SkyLight_exports.txt`: All 2,917 exported symbols from `SkyLight.framework` in the active dyld shared cache.
  - `SkyLight_sls_apis.txt`: The 1,482 `_SLS...` private WindowServer / SkyLight C function entry points.
  - `SkyLight_function_starts.txt`: 20,358 function start offsets for disassembly & reverse engineering.
  - `WindowManager_exports.txt`: 4,526 exported symbols from `WindowManager.framework`.
