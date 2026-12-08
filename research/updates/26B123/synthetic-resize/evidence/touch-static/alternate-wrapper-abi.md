# Current-build targeted event wrapper ABI

Scope: read-only static inspection of the archived macOS 27.2 / 26B123 SkyLight binary and installed public SDK headers. No helper build, runtime invocation, event posting, settings change, or product edit was performed.

## Candidate ABI

Both current exported functions are callable with the following ABI-derived declaration:

```c
typedef int32_t (*PostEventToPSNFunction)(CGEventRef event, ProcessSerialNumber target);
```

The second argument is the SDK's `ProcessSerialNumber` **by value**, an 8-byte aggregate containing `UInt32 highLongOfPSN; UInt32 lowLongOfPSN;` (MacTypes.h:522). No manual endian packing is required. A pointer in this argument position is wrong. The function names are `SLEventPostEventToPSN` and `SLSEventPostEventToPSN` for `dlsym`; leading underscores in `nm` are Mach-O symbol notation.

Evidence:

- `_SLEventPostEventToPSN` at 0x18289b4dc: x0 is validated as a CGEvent-like object (backing record +0x18, magic +0x10); x1 is stored as one 8-byte value to stack at 0x18289b4fc. The wrapper then calls `SLPSPostEventRecordTo(stack, backingRecord)` at 0x18289b520-524.
- `_SLSEventPostEventToPSN` at 0x18289b618 is equivalent: x1 stored at 0x18289b638; stack pointer and backing event record passed at 0x18289b65c-660.
- Both preserve the result from `SLPSPostEventRecordTo`. Its unavailable-port case returns1003; `_CGSEncodeEventRecord` returns1000/1001 for invalid data/record, otherwise forwards the encode callback's status. `_encodeEventRecordForPostTo` processes 32-bit Mach/MIG status values, returning the low32 bits. Therefore `int32_t` is the evidenced ABI; semantic typedef names such as CGError/OSStatus cannot be recovered from machine code alone.

Resolve the target with the installed public declaration `OSStatus GetProcessForPID(pid_t pid, ProcessSerialNumber *psn)` (HIServices/Processes.h:762) and require success. It is deprecated since10.9 but still declared and is already used by OmniWM. Assert sizeof(ProcessSerialNumber)==8, offsetof(highLongOfPSN)==0, offsetof(lowLongOfPSN)==4. Pass the structure itself to the wrapper.

## How this differs from CGEventPostToPid

`SLEventPostToPid` packages a PID-style PSN then calls `SLEventPostToPSN`, which invokes `postEventsWithStyle(style2, ... )`; that client serializes via `_CGSEncodeEventRecord` and sends the resulting bytes through the event-server port / event-tap-data MIG family.

The alternate wrappers instead call `SLPSPostEventRecordTo`, obtain the primary connection send port, serialize using the **same** `_CGSEncodeEventRecord`, then send the bytes using `_encodeEventRecordForPostTo` on the primary-connection route. The callback normalizes the actual PSN at 0x18289b6f0-700 and sends a Mach request via the message path at 0x18289b784-7a0. This is a materially different targeted transport after serialization.

The callback explicitly calls `tccPostEventService().requestAccess()` at 0x18289b6e8-6ec, as `postEventsWithStyle` does. No permissions or SIP bypass follows from selecting this route. A zero return code would confirm acceptance by that request only; successful delivery and native resize still require receiver evidence.

## Limits and gate

- No independent declaration for these private wrapper names or external caller was found in the bounded local research/Sources/SDK search. The parameter shape is directly proven by the current wrappers and their callee, not a historical header guess.
- The public SDK's `CGEventPostToPSN(void *psn, CGEventRef)` is a **different** function and has different argument order and PSN indirection. Do not reuse its function-pointer type here.
- This route shares the record encoder. If serialization loses the IOHID attachment before transport, it cannot solve that loss.
- The static wrapper/callback has no explicit CG event-type18 filtering in the inspected bounds, but server dispatch behavior remains unknown.
- It has not been executed by this analysis, and no claim is made that direct touch delivery works, is faster, or needs SIP disabled.

Retained assembly: `_SLEventPostEventToPSN.asm.txt`, `_SLSEventPostEventToPSN.asm.txt`, `SLPSPostEventRecordTo.asm.txt`, `alternate-encodeEventRecordForPostTo.asm.txt`, `alternate-CGSEncodeEventRecord.asm.txt`. SDK references are installed MacOSX.sdk headers, not arrival-date evidence.
