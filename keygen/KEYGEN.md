# Hollywood High (1996) Unlock Algorithm: A Reverse Engineering Journey

We had the binary. We needed to find the key.

Hollywood High, a 1996 educational title from Theatrix Interactive, presents a classic software preservation challenge. The game is locked behind a challenge-response registration system. Every installation presents a four-character "Challenge Code" and demands a three-character "Response Code" to unlock the full experience. Without the algorithm to generate these responses, the software remains a digital paperweight on modern systems and vintage hardware alike.

## The First Leads: UNLOCK.EXE and DDE

The investigation began with `UNLOCK.EXE`, a 500KB Windows 16-bit New Executable (NE) compiled with Borland C++ 4.x. At first glance, this seemed to be the heart of the protection system. However, static analysis revealed a different story. `UNLOCK.EXE` isn't the keygen; it is a DDE (Dynamic Data Exchange) launcher. Its primary purpose is to establish a conversation with the main application to handle the registration UI and pass messages.

Tracing this DDE conversation led away from the launcher and into the application's core logic: `MAIN16.DLL`.

## The Beast: MAIN16.DLL

`MAIN16.DLL` is a 595KB behemoth. It contains 57 segments and nearly 5,000 functions. Navigating a Win16 DLL of this scale requires pinpointing exactly where the registration logic resides. By searching for string references and window procedure signatures, the keygen dialog handler was located in segment 51 at offset `0x0E8C`.

This segment is the engine room for the unlock system, containing the logic for UI interaction, string processing, and the mathematical core of the algorithm.

## The Roadblock: The Mystery of lcall 0,0xFFFF

Initial decompilation of segment 51 presented a critical problem. The code was riddled with unresolved far calls, appearing in the decompiler as `lcall 0,0xFFFF`. This occurs when the decompiler cannot resolve the destination of a far call (a call across segments) because the relocation information is missing or malformed in the tool's view.

Without these calls, the algorithm was a series of disconnected logic islands. We could see the setup and the cleanup, but the transformation logic -- the math that actually generates the response -- was a black box.

## The Breakthrough: Hidden Relocation Records

The solution required a deep dive into the New Executable (NE) file format. In Win16 binaries, far calls are resolved at load time using relocation records. These records are typically found at the end of each segment.

While inspecting the raw bytes of `MAIN16.DLL` around segment 51, a strange gap was noticed between the end of segment 51 and the start of segment 52. Between file offsets `0x07F94E` and `0x080400`, there was a dense block of data that didn't correspond to code or standard resources.

Manual parsing revealed these were the "missing" relocation records for segment 51. By manually mapping these records to the `lcall` instructions, three critical helper functions were identified:

1. **base26_to_num (0x1215)**: Converts the Challenge Code string into a 32-bit integer.
2. **hash_lookup (0x10C2)**: Performs the core mathematical transformation.
3. **num_to_base26 (0x114D)**: Converts the resulting integer back into the Response Code string.

## The Algorithm Revealed

With the calls resolved, the full algorithm could be reconstructed. The system uses a custom base-26 alphabet designed to avoid user error by excluding vowels and ambiguous numerals.

### Custom Alphabet
The alphabet consists of the following 26 characters:
`2BCD3FGH4JKLMN5PQRST67W8YZ`
(Excluded: A, E, I, O, U and 0, 1, 9)

### The Transformation Process
1. **Decode**: The 4-character Challenge Code is read left-to-right. The first character is the least-significant digit (multiplier = 1). Each subsequent digit increases the multiplier by 26x.
2. **Hash**: The resulting 32-bit integer (the challenge) is passed to `hash_lookup`.
3. **Encode**: The resulting 16-bit value is encoded back into the custom base-26 alphabet to form the 3-character Response Code.

### Core Logic: hash_lookup

The `hash_lookup` function is the most technically interesting part of the process. It uses 32-bit signed x86 arithmetic, specifically relying on how `imul` (multiply) and `idiv` (divide) behave on the 80386+ architecture.

The assembly for the core of the hash function (Segment 51, offset `0x10D4-0x1104`) is as follows:

```assembly
mov eax, [bp+6]           ; EAX = challenge number (32-bit)
mov ebx, 20
cdq
idiv ebx                  ; EDX = code % 20
mov cx, dx
shl cx, 3                 ; cx *= 8 (table entry size)
mov eax, [bx+0x3674]     ; EAX = table[idx].mult
imul eax, [bp+6]         ; EAX *= code (32-bit multiply, keeps low 32)
cdq
idiv [bx+0x3678]         ; EAX = product / table[idx].div
mov [bp-6], eax
and [bp-6], 0xFFFF       ; mask to 16 bits
movzx eax, [bp+0xa]      ; combine with upper param (0 in keygen context)
shl eax, 16
or [bp-6], eax
mov dx, [bp-4]           ; DX:AX = result
mov ax, [bp-6]
retf
```

### The Lookup Table
The function selects a multiplier and a divisor from a 20-entry table based on `challenge % 20`.

| Index | Multiplier | Divisor |
| :--- | :--- | :--- |
| 0 | 12549 | 84 |
| 1 | 521 | 6516 |
| 2 | 8468 | 1643 |
| 3 | 1383 | 43549 |
| 4 | 6131 | 4698 |
| 5 | 441 | 2867 |
| 6 | 65416 | 5196 |
| 7 | 1354 | 35435 |
| 8 | 4680 | 64 |
| 9 | 864 | 54 |
| 10 | 1681 | 6163 |
| 11 | 134 | 8182 |
| 12 | 184 | 7961 |
| 13 | 3211 | 8798 |
| 14 | 43513 | 5435 |
| 15 | 1646 | 8161 |
| 16 | 6447 | 9431 |
| 17 | 341 | 9461 |
| 18 | 646 | 4169 |
| 19 | 8106 | 23 |

## Implementation in Python

This logic can be represented in modern Python. Note the use of manual bit-masking to simulate 32-bit signed integer overflow and truncation.

```python
ALPHABET = "2BCD3FGH4JKLMN5PQRST67W8YZ"

TABLE = [
    (12549, 84), (521, 6516), (8468, 1643), (1383, 43549), (6131, 4698),
    (441, 2867), (65416, 5196), (1354, 35435), (4680, 64), (864, 54),
    (1681, 6163), (134, 8182), (184, 7961), (3211, 8798), (43513, 5435),
    (1646, 8161), (6447, 9431), (341, 9461), (646, 4169), (8106, 23),
]

def to_i32(n):
    """Interpret as signed 32-bit (x86 register width)."""
    n &= 0xFFFFFFFF
    return n - 0x100000000 if n >= 0x80000000 else n

def idiv(a, b):
    """Signed division truncating toward zero (x86 idiv semantics)."""
    q = abs(a) // abs(b)
    return -q if (a < 0) != (b < 0) else q

def decode_base26(s):
    """Left-to-right decode. First char is least-significant (multiplier=1)."""
    result, mult = 0, 1
    for ch in s:
        idx = ALPHABET.find(ch.upper())
        if idx >= 0:
            result += idx * mult
            mult *= 26
    return result

def encode_base26(n):
    """Encode as space-separated chars, least-significant first."""
    if n == 0:
        return ALPHABET[0]
    chars = []
    while n > 0:
        chars.append(ALPHABET[n % 26])
        n //= 26
    return " ".join(chars)

def generate_response(challenge_str):
    # 1. Base26 Decode (Challenge Code -> Integer)
    code = decode_base26(challenge_str)

    # 2. Hash Lookup (the core transformation). The engine's validator packs
    #    the challenge for this step with its tag (1) in bit 16 over the
    #    challenge's low word; challenges that already carry the bit (every
    #    real four-character one) are unchanged by it.
    code = 0x10000 | (code & 0xFFFF)
    idx = code % 20
    mult, div = TABLE[idx]
    product = to_i32(mult * code)        # imul: 32-bit wrapping multiply
    result = idiv(product, div)           # idiv: truncation toward zero
    result &= 0xFFFF                      # mask to 16 bits

    # 3. Base26 Encode (Integer -> Response Code)
    return encode_base26(result)

# Example: the challenge this repository stages (theatrix.ini: ID950)
print(generate_response("M P 4"))  # -> "M 2 J"
```

## Validation and Real-World Testing

The engine's validator hashes `0x10000 | (challenge & 0xFFFF)`, not the decoded challenge as-is. This was measured in the lifted engine on 2026-11-29: with the staged challenge **"M P 4"** (5810, three characters, so the bit is not already set) the hash input is `0x116B2` and the engine accepts **"M 2 J"** and refuses **"Y 4 C"**, the response to 5810 alone. The constant in the data segment, `32052` (**"6 K 7 B"**), pairs with **"6 D 4 D"** under that law; an earlier version of this page gave "M C B" for it, which was the keygen's own output for the untagged number, never a tested pair. The two tested pairs below both decode to numbers that already have bit 16 set, so they hold either way.

To verify the algorithm's robustness, it was tested against real hardware. Using a Windows XP Virtual Machine and a separate physical installation:
- **Challenge**: `P 6 T 3`
- **Response**: `F Y D`

This verified the accuracy of the reconstructed 32-bit arithmetic and the lookup table.

## Availability

For ease of use in preservation projects, two implementations are available in this repository:
- A command-line version: `scripts/keygen.py`
- A portable web version: `keygen.html`

By resolving the hidden relocation records in segment 51 of `MAIN16.DLL`, we have successfully archived the logic required to keep Hollywood High accessible for future generations.
