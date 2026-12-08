# QuartzCore follow-up: static mechanisms and exact review coverage

Context: macOS 27.2 build 26B123 to macOS 27.3 build 26C5035r, captured arm64e. Assembly inputs are the already completed bounded Ghidra exports in the existing expanded/out evidence folders (source paths and SHA-256 values are in [the coverage ledger](coverage-and-imports.json)). Reproduce this evidence with `python3 -I -B preserve-coverage.py --output coverage-and-imports.json` on the matching new host. Cache inputs are read-only; only the selected output is written.

The seven previously deferred intersector bodies and all nine gain-map CARenderUpdate exports now have whole bounded assembly-body coverage. This follow-up read 47 of the 81 generated current QuartzCore bodies in full, sampled or read partial ranges of 11 more, and did not read 23. All nine old intersector bodies were read. Three connected SkyLight bodies have call/branch-neighborhood samples only. The full 5,241-instruction `swap_gain_map` body and both generator bodies remain unreviewed. These counts describe this follow-up, not all prior work, and do not mean all 532 generated bodies in the larger investigation were read.

## Intersector: old stubs become a bitmap-derived rectangle hierarchy

All nine old exports are bounded stubs: Create and deserializer return null, Destroy returns, Build/Intersects/RectCount/CopyRects return zero, serializer returns null; GetTopLevelRect loads a constant rectangle. Their exact addresses and full text hashes are in `old_quartzcore`.

Current Create at `0x18dfb512c` allocates and zeroes a 24-byte vector-shaped object. Destroy at `0x18dfb5160` accepts null, releases backing storage and the object. Build at `[0x18dfb51bc,0x18dfb5870)` validates object, nonzero dimensions/rowbytes, format `0x42475241`, data pointer, threshold below 1, and rowbytes at least width times four (assembly lines 15–43). It allocates a width-times-height byte plane, calls `vImageExtractChannel_ARGB8888` at `0x18dfb52bc` and `vImageHistogramCalculation_Planar8` at `0x18dfb52e4`. Import identities are independently resolved from installed cache branch islands, slot-chain encoding, actual cached export tries and retained raw-export blocks in `new_import_proofs`.

Build selects an alpha-plane threshold using the histogram, scans rows for samples above that threshold (lines 120–159), emits packed four-uint16 rectangles, merges compatible adjacent rows (195–258), and coarsens the temporary rectangle set according to the caller's nonzero limit or default 3000, with a maximum of 3000 (268–357). The vector is laid out as a binary hierarchy and passed to `CA::build_heap` at `0x18dfb57d8`. That helper `[0x18dfb48a4,0x18dfb49fc)` was also read in full: it recursively visits children `2*i+1` and `2*i+2` and forms parent bounding rectangles. This supports a bitmap-derived spatial hierarchy, not an observed timing/performance claim.

IntersectsLayer `[0x18dfb5870,0x18dfb5a94)` rejects null/empty geometry and selects Pill, Circle, RoundedRectangle or Rect traversal helpers according to rectangle dimensions and supplied corner radius. Calls are respectively `0x18dfb593c`, `0x18dfb59a4`, `0x18dfb5a2c`, `0x18dfb5a4c`. A hit can write two converted doubles through the optional output pointer (lines 121–125). The four helper bodies were not read in this follow-up. RectCountForLevel `[0x18dfb5a94,0x18dfb5b08)` rejects level above 31 and bounds the level's binary-heap interval by vector size. CopyRectsForLevel `[0x18dfb5b08,0x18dfb5bc4)` additionally checks destination, limits copying to caller capacity, and converts packed uint16 components to four doubles per output rectangle. GetTopLevelRect returns the first rectangle or a constant fallback.

Serializer `[0x18dfb5c0c,0x18dfb5cec)` rejects null/empty or more than 3000 nodes and emits a 12-byte header plus raw eight-byte nodes. Header fields are uint32 magic `0x494e5452` (bytes `52 54 4e 49`), uint16 version 1, uint16 node size 8, uint32 count (lines 16–28). Deserializer `[0x18dfb5cec,0x18dfb5e0c)` checks nonnull bytes, minimum length 13, those three header constants and exact length `12+8*count` (lines 20–44), then allocates and copies the node bytes. Its bounded body does not contain the serializer's count<=3000 check. No malformed-input execution was performed.

## Nine render-update exports

Each following export's complete bounded assembly was read. Exact line/VM intervals and hashes are in `new_quartzcore`.

| Export | VM | Observed behavior |
| --- | --- | --- |
| CARenderUpdateCopyGainMaps | `0x18e0200d0` | Tail-calls WithOptions with option word zero. |
| CARenderUpdateCopyGainMapsWithOptions | `0x18e0200d8` | Reads gain/exclusion linked lists at source+0x530/+0x538, combines transforms and adds corresponding entries to the destination Update. Bit 1 skips all copying; bit 0 filters gain entries by entry+0xad bit 0; bit 2 is forwarded to add_gain_map_layer; bit 3 skips exclusions. Names for these option bits are not asserted. |
| CARenderUpdateFlushGainMaps | `0x18e020504` | Sets/clears bit 1 at update+0x540 according to the second argument; does not itself flush hardware. |
| CARenderUpdateGetGainMapIntersectionWithContent | `0x18e020524` | Validates three pointers, takes list+0x530, tails to the common intersection helper without layer-info output. |
| CARenderUpdateGetGainMapIntersectionWithContentInfo | `0x18e0207ac` | Validates five pointers, takes the same list, tails to common helper with output info. |
| CARenderUpdateGetGainMapLayerCount | `0x18e0207d0` | Counts links from update+0x530; null returns zero. |
| CARenderUpdateGainMapLayerInfoCreate | `0x18e0207ec` | Allocates pointer array plus contiguous count-times-0x30 storage; each pointer addresses one record and its first byte is initialized to 1. |
| CARenderUpdateGainMapLayerInfoDestroy | `0x18e02088c` | Accepts null, frees contiguous storage through array[0], then pointer array. |
| CARenderUpdateCopyGainMapInfoFromUpdate | `0x18e0208d0` | Validates source/output/capacity, walks up to min(list count,capacity), filling records through gainmap_layer_to_info; returns a Boolean-style result, not a copied count. |

The common intersection helper `[0x18e020544,0x18e0207ac)` combines the caller affine transform with each candidate's stored transform, computes transformed bounds and a scaled corner radius, invokes CAContentIntersectorIntersectsLayer at `0x18e020700`, and fills optional gain-map info at `0x18e020764` after a hit. Filtering includes entry+0xac and a debug-controlled check of entry+0xab (lines 39–48 and 120–123). `gainmap_layer_to_info` `[0x18e020978,0x18e020a68)` writes header bytes 1/1, transformed bounds at output+0x10, entry flag+0xab into output+2 and corner-radius-derived info at output+0xc. Full exact public C prototypes are not inferred from decompiler parameter numbering.

## Layer property and render bridge

Getter/setter assembly passes property atoms through CA::Layer's getter `0x18de2fe34` and setter `0x18de2d048`. Fully read pairs: renderMode atom0x27e/type3, resolutionTransitionStrength atom0x285/type0x11, exclusionMode atom0xfa/type3, bitmapSampleAlphaThreshold atom0x47/type0x12, exclusionBitmapSeed atom0xf9/type0xc. Lines 9–15 only were sampled for the Boolean pairs: disableResolutionTransition atom0xce, maskableByExclusionLayers0x21b, intersectsContents0x1e0 and pinned0x24f, all type6. Whole wrappers for these sampled pairs are not claimed reviewed.

Both classes' defaultValueForKey, didChangeValueForKey, _renderLayerDefinesProperty and observer-notification implementations were read in full. The change notification path recognizes the class's atom list and calls `0x18de3b0bc` with flag0x10000 before superclass handling; the render-defines path accepts the same property families and falls back to the superclass. Exact default object values and observer-selector name resolution were not independently decoded here.

CAGainMapLayer::_copyRenderLayer `[0x18df59358,0x18df59600)` obtains the superclass render layer and, under commit flags+2 bit0, creates a 24-byte render subclass type0x14. Mode maps to byte+0x10, strength to float+0x14 and four Boolean results to bits0x100/0x200/0x400/0x800 of flags+0xc; it attaches the subclass through `0x18de59a88`. CAGainMapExclusionLayer counterpart `[0x18df59dd8,0x18df59ff0)` creates 32-byte subclass type0x15, writes mode+0x10, converted threshold float+0x14 and seed+0x18, then attaches it. Symbol/selector binding for each Objective-C bridge call was not independently resolved in this follow-up.

CA::Render::GainMapLayer get_property/set_property at `0x18e19e07c/0x18e19e0e0` handle the strength atom0x285 and disable-transition atom0xce; setter compares the latter numerical value to 0.5 before toggling flag0x100. Its encode body at `0x18e19e138` emits mode byte and four-byte strength after superclass encoding; decoder constructor `0x18e19e1e0` reconstructs them, rejecting mode>=4 to zero. These bodies were read in full; the many other generated GainMapLayer methods were not all read.

Update::add_gain_map_layer `[0x18e016220,0x18e0163a4)` validates type0x14, creates a 0xb8-byte update-list entry, retains source layer, copies transform and mode/flags/strength and links at update+0x530. add_gain_map_exclusion_layer `[0x18e0163a4,0x18e0164b0)` validates type0x15, copies transform/mode/threshold/seed and links at update+0x538. Both have the same debug-byte early exit at `0x1ed9f8597`. Thus the API layer properties have a concrete render-subclass/update bridge; property declarations alone did not establish this.

## Connected cursor and hardware encoder path: bounded samples

WSCACursorTestCenterHUDIntersection at `0x18277c138` samples show intersector retrieval, serialization-SPI availability gates, gain-map-info availability gates, dynamic common-intersection call at `0x18277c3c8`, fallback dynamic intersection call at `0x18277c5c4`, and forwarding to centerhud_intersection_changed at `0x18277c5e8`. Supporting C names the dynamic accessor helpers at `0x18298b02c` and `0x18298acdc`; this follow-up did not independently reread all those helper bodies. update_exclusion_layer and centerhud_intersection_changed have call/branch samples recorded, not whole-body review or runtime visual-effect proof.

swap_gain_map entry lines1–120 checks the once-cached CADeviceSupportsHWGainMap flag at `0x1eb6909c0` equals1 before continuing, reads update+0x530 and consults update+0x540 bit1. Lines4470–4510 dispatch to generator variants `0x18e1fa8ec` and `0x18e1fb298`; their sampled call sites StartRow and EmitRun identify generation of encoded row runs. Lines1748–1763 and4840–4905 prove the concrete backend API chain through independently resolved current-cache imports:

| Stub | Exact cached export | Target |
| --- | --- | --- |
| 0x190119d00 | IOMFBGainEncoderCreate | 0x1b5ede018 |
| 0x190119d10 | IOMFBGainEncoderDestroy | 0x1b5ede08c |
| 0x190119d20 | IOMFBGainEncoderEmitRun | 0x1b5ede108 |
| 0x190119d30 | IOMFBGainEncoderFinishEncoding | 0x1b5ede164 |
| 0x190119d40 | IOMFBGainEncoderStartRow | 0x1b5ede090 |
| 0x190119d50 | IOMFBGainMapRelease | 0x1b5ede438 |
| 0x19011a1d0 | IOMobileFramebufferSwapSetGainMap | 0x1b5ede4a8 |

FinishEncoding at `0x18e1f9b64` returns the object passed to call stub `0x19011a1d0` at `0x18e1f9b74`, then GainMapRelease and encoder destruction. That submission stub independently resolves to IOMobileFramebufferSwapSetGainMap at `0x1b5ede4a8`. The source block's actual hardware-support result, dynamic display conditions, complete generator math, all exclusion modes and their runtime effects are unmeasured. The backend exists and is connected statically; support or activation on the user's hardware is not established.

`coverage-and-imports.json` retains each import's cache UUID/file/mapping/file offset, raw stub and slide-v5 slot bytes, chain membership, decoded unslid target, cached Mach-O UUID/trie identity and exact retained raw-export block/symbol line. The installed/preserved cache-map SHA-256 matches `dd82ebb7156cd555fbc7bd5d4b90ae6b3e7cfdf4067707d50be7097712cb2b01`. No old cache-island bytes were available, and no PAC authentication or actual execution was observed.
