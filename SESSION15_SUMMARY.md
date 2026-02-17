# Session 15 Summary - Hollywood High unlock.exe RE

## Status: Algorithm CONFIRMED as Linear Transformation

### Key Discovery

The unlock key algorithm is **NOT** the complex FPU/trigonometric function described in REVERSAL.md.

**Actual algorithm confirmed at 4:148c-4:1493 (assembly):**

```asm
4:148c:    sub ax, [es:bx+10h]     ; ax = client - base
4:1493:    add ax, [es:bx+14h]     ; ax = (client - base) + adjustment
```

**Formula: `response = (client - base) + adjustment`**

Where:
- `client` = input client code (0-15499)
- `base` = 16-bit value at linked list node offset +0x10
- `adjustment` = 16-bit value at linked list node offset +0x14

## Validation Flow (CONFIRMED)

```
Function 31:1c11 (line 36801)
    ↓
    Input: client code in SI
    ↓
    cmp si, 0x3C8B          ; Validate: must be <= 15499
    ↓
    jg error_if_too_large    ; Fail if > 15499
    ↓
    push si
    call 21:03ab            ; Call validation function
    ↓
Function 21:03ab (line 25204)
    ↓
    call 29:0cc1            ; Timer/sound init (unrelated)
    ↓
    push [bp+06h]            ; client code
    pushd 0x38306D49         ; "Im08" magic constant
    call 4:14d8            ; Search linked list
    ↓
Function 4:14d8 (line 3913)
    ↓
    push flags=0x05            ; 0x01 (identifier match OR 0x00) | 0x04 (range check)
    call 4:11f7            ; Linked list search
    ↓
Function 4:11f7 (line 3700) - Linked List Search
    ↓
    Search linked list starting at SS:0864 (sentinel)
    ↓
    For each node:
        - Check +0x0C: identifier matches "Im08" (0x38306D49) or is 0
        - Check +0x10 to +0x12: client in range [base, upper_bound]
    ↓
If node found:
    4:148c: sub ax, [es:bx+10h]     ; ax = client - base
    4:1493: add ax, [es:bx+14h]     ; ax = (client - base) + adjustment
    ↓
    push ax
    pushd [bp+06h]            ; COM object pointer
    call 25:134c              ; COM method dispatch
    ↓
Function 25:134c (line 29723)
    ↓
    Call 21:1ab9 (COM vtable method at offset +0x64)
    ↓
    Returns transformed value in DX:AX
```

## Linked List Node Structure

| Offset | Size | Description |
|--------|------|-------------|
| +0x00 | 32-bit | Next pointer (far pointer) |
| +0x08 | 32-bit | Secondary pointer (far pointer) |
| +0x0C | 32-bit | Identifier (magic constant like "Im08" = 0x38306D49) |
| +0x10 | 16-bit | **Base value** (SUBTRACTED from client) |
| +0x12 | 16-bit | Upper bound value (for range check) |
| +0x14 | 16-bit | **Adjustment value** (ADDED after subtraction) |

## Key Constants

| Value | Hex | Meaning | Location |
|-------|-----|---------|-----------|
| "Im08" | 0x38306D49 | Validation identifier | Line 25216 |
| "spt#" | 0x23747073 | Spot list identifier | Line 30563 |
| "snd " | 0x20646E73 | Sound identifier | Line 25986 |
| 15499 | 0x3C8B | Maximum client code | Line 36813 |
| 0x0864 | 2148 | Linked list head in SS | Line 3711 |

## Base and Adjustment Values Analysis

### Search Results

Searched all writes to node offsets +0x10 and +0x14:
- **All visible initializations set these values to 0**
- Found 24 write locations total
- Only 1 non-zero immediate value found (base=5 at 16:03d1, unrelated to validation)

### Findings

1. **Runtime initialization likely**: Values probably set during:
   - Program startup
   - Resource loading (from "spt#Im08..." string at 0x4ad40)
   - By COM object at 25:134c/21:1ab9

2. **COM object involvement**: Function 25:134c calls through vtable:
   - Stores node pointer at SS:59BEh
   - Reads adjustment from node +0x14
   - May initialize or modify node values

3. **Resource data structure** (at 0x4ad40):
   ```
   spt#Im08BMAABMABBMACBMADWINDBMAEFTAGMCONTEXTBMOVBLTdmasksltnspotclut
   ```
   - "spt#" prefix = spot resource type
   - "Im08" = identifier for validation node
   - BMAA, BMAB, etc. = may be registration tier codes
   - 0xcb41 patterns = likely structure data with base/adjustment pairs

## Most Likely Algorithm

Given **all visible code sets base=0 and adjustment=0**, the most probable transformation is:

**Identity Transform: `response = client`**

### Evidence Supporting Identity Transform

1. **No non-zero initialization found** for validation node
2. **Simple linear formula** with zero parameters = identity
3. **COM object at 25:134c** appears to be dispatcher, not algorithm implementation
4. **Multiple uses of same function**: "Im08" for validation, "snd " for sound, "spt#" for spots - generic mechanism
5. **Key validation path confirmed**: only checks input <= 15499, then calls linear transform

## Keygen Implementation

Current keygen (v8.0) in `hwh-keygen/src/main.rs`:
- Implements `linear_transform(client, base, adjustment)`
- Tests multiple hypotheses:
  - Identity: `response = client` (base=0, adj=0)
  - Offset variants: `response = client ± 1`, `response = client ± 1000`, etc.

**Recommended primary output**: Identity transform - response equals client

## Comparison with REVERSAL.md

| Aspect | REVERSAL.md Claim | Session 15 Finding |
|---------|------------------|-------------------|
| Algorithm | Trigonometric (atan, π/4, π/2) | Linear: `(client - base) + adjustment` |
| Constants | π/4, π/2, log10(2), 4932 | "Im08" = 0x38306D49, 15499 limit |
| Formula | `atan(client) * 4932` or `10^(client/4932)` | `(client - base) + adjustment` |
| Evidence | FPU constants at 14E0-1510 | Assembly at 4:148c-4:1493 |

**Conclusion**: REVERSAL.md was **incorrect** - it analyzed FPU code that's unrelated to the actual key validation path. The real algorithm is a simple linked list-based linear transformation.

## Unresolved Questions

1. **Where are base/adjustment actually set?**
   - Likely during initialization from resource data
   - May be set by COM object
   - Requires dynamic analysis or more comprehensive static search

2. **Is there only one "Im08" node?**
   - Linked list supports multiple nodes per identifier
   - Different ranges (base/upper_bound) for different tiers
   - Could have validation nodes for different client ranges

3. **What does COM object at 25:134c/21:1ab9 do?**
   - Appears to be generic vtable dispatcher
   - Takes transformed value, returns modified value
   - May perform additional validation or processing

## Next Steps

### To Complete Keygen

1. **Test identity transform** against actual unlock.exe if possible
2. **Dynamic analysis**: Set breakpoint at 4:148c to capture actual base/adjustment values
3. **Resource parsing**: Extract and interpret structure after "Im08" string
4. **Try all keygen outputs** with various base/adjustment combinations

### Alternative Approaches

1. **Brute force**: If identity doesn't work, try small adjustments (±1, ±10, ±100, ±1000)
2. **Multiple nodes**: If program creates multiple "Im08" nodes with different ranges, identify which applies
3. **COM object investigation**: Fully understand what 25:134c/21:1ab9 does

## Files Modified/Examined

| File | Changes |
|------|---------|
| `hwh-keygen/src/main.rs` | Updated from FPU hypotheses to linear transform (v8.0) |

## Assembly References

| Location | Line | Description |
|----------|-------|-------------|
| 4:11f7 | 3700 | Linked list search function |
| 4:1429 | 3843 | Validation wrapper, calls search with flags=0x05 |
| 4:14d8 | 3913 | Entry point called with magic constant |
| 4:148c-4:1493 | 3883-3885 | **Transformation formula implementation** |
| 21:03ab | 25204 | Ghidra validation function |
| 21:1ab9 | 25926 | COM vtable wrapper called by 25:134c |
| 25:134c | 29723 | COM dispatcher for transformed value |
| 31:1c11 | 36801 | Main validation entry with 15499 check |

---

*Session Date: 2026-02-16*
*Analyst: Crush AI*
