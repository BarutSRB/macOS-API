# CARenderUpdate construction lifecycle: bounded static result

**macOS27.3 build26C5035r arm64e.** All five Begin,102 Begin2 and27 Finish instructions were read from the retained QuartzCore binary. No live calls or builds. [Exact operands, coverage and hashes](render-update-lifecycle-proof.json).

A real allocator exists: [Begin2](render-update-begin2.asm)73–88 requests0x5a0bytes and calls `CA::Render::Update::Update(void*, unsigned long, double, CVTimeStamp const*, unsigned int, unsigned int, unsigned int, CA::Bounds const&, unsigned int)` (types supported by its mangled C++ symbol). [Begin](render-update-begin.asm)1–5 is an adapter supplying zero for two of the Begin2 arguments.

This is not a context-free zero-argument creation function. Begin2 saves and forwards opaque original x0 and original x1; it forwards d0, the CVTimeStamp pointer original x2 and several options. It unconditionally reads the geometry pointer original x5 at+0x10 (line23) and+0 (line50), converting normalized/clipped double geometry into a local integer bounds record. No null/dummy-pointer safety is established for those forwarded private constructor inputs. The initializer/destructor's complete caller and context contracts were not read under this limited request.

There is no CARenderUpdateEnd export. [Finish](render-update-finish.asm)1 accepts null;7–13 can call added_all_contexts(false) depending on Update state;14–26 invokes the private destructor and deallocation stub. Thus Finish is not merely a harmless free of arbitrary memory.

**Verdict:** the allocation/cleanup pair is concrete, but a valid meaningful standalone-process Update producer is not yet established. The unresolved private construction/context contract is the blocker to directly testing the nine gain-map update functions with real objects. Creating a fake structure or assuming a null renderer/context is valid would guess the very contract under test. Conversely these entry bodies do not prove the APIs require WindowServer; server-only status remains unknown. The bounded investigation stops here.

The existing SDK QuartzCore.tbd lists Begin/Begin2/Finish, but no original public header declaration was found in the bounded header search. Export/link presence alone is not a public API classification or lifecycle guarantee.
