# macOS 27.2 (26B5101f) API snapshot

Taken 2026-10-06 with `tools/snapshot.sh`. 4113 libraries in the dyld shared cache, 4676841 exported symbols, 1491 `SLS` functions in SkyLight.

Window-management libraries covered in detail: SkyLight, WindowManager, WindowManagement, MultitouchSupport, HIServices, HIToolbox, CoreGraphics, CoreDisplay, QuartzCore, AppKit.

| Path | Contents |
|---|---|
| `Symbols/` | SkyLight and WindowManager exports, SkyLight `SLS` functions and function starts, in the same `dyld_info` format as `macos27` |
| `Cache/images.tsv` | Every library in the dyld cache with its UUID; a new UUID means the binary changed |
| `Cache/exports.tsv.gz` | Every exported symbol of every library, public and private: `library<TAB>symbol[<TAB>flags]` |
| `Cache/*.map` | Apple's address map of this cache build |
| `Strings/` | C strings (AX attributes, notification names, defaults keys) of the window-management libraries, Dock and WindowManager.app |
| `ObjC/` | Objective-C classes, ivars, properties and methods each window-management library defines, including categories on other classes |
| `Binaries/` | Standalone Mach-O copies of the window-management libraries for Ghidra, otool or nm |
| `System/Library/` | Live SkyLight.framework bundle (WindowServer, WSInfo, plists), Dock.app and WindowManager.app |
| `tools/` | The scripts that produced this snapshot |
| `Diff/` | Output of `tools/compare.sh` against older snapshots |

`Binaries/` comes from Xcode's `dsc_extractor.bundle`. Their UUIDs match the live libraries, but the extractor leaves the export trie empty and drops Swift-mangled exported names, so `Symbols/` and `Cache/exports.tsv.gz` are the authoritative export lists.

Public headers come from the SDK, which a macOS update does not change; Xcode and Command Line Tools updates do.

## After the next macOS update

```bash
/Users/barut/Desktop/macos27.2-26B5101f/tools/snapshot.sh ~/Desktop/macos<new-version>
/Users/barut/Desktop/macos27.2-26B5101f/tools/compare.sh /Users/barut/Desktop/macos27.2-26B5101f ~/Desktop/macos<new-version>
```
