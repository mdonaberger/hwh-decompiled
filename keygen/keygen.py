#!/usr/bin/env python3
"""
Hollywood High (1996) - Unlock Key Generator
=============================================

VERIFIED reverse-engineered from MAIN16.DLL segment 51.

The keygen computation was confirmed by parsing the NE relocation records
stored in the gap between segment 51 and segment 52 (file offsets 0x07F94E-
0x080400). These relocations resolve the `lcall 0,0xFFFF` far calls in the
keygen dialog handler at offset 0x0E8C:

  Relocation at 0x0EC4 -> segment 51, offset 0x1215 (base26_to_num)
  Relocation at 0x0ED8 -> segment 51, offset 0x10C2 (hash_lookup)  <-- THE COMPUTATION
  Relocation at 0x0EEF -> segment 51, offset 0x114D (num_to_base26)

Algorithm:
  1. Decode challenge code from base-26 string to number (func_0033_1215)
  2. Compute: index = number % 20
              result = (table[index].mult * number) / table[index].div
              result &= 0xFFFF                           (func_0033_10c2)
  3. Encode result as base-26 string (func_0033_114d)

Uses 32-bit signed integer arithmetic (x86 idiv semantics with truncation
toward zero). The 32-bit multiply may overflow; we simulate this with
wrapping to match x86 `imul eax, r/m32` behavior.

Usage:
  python3 keygen.py                    # Use default challenge (6 K 7 B)
  python3 keygen.py <challenge_code>   # Use specific challenge code
  python3 keygen.py --all              # Show all challenge/response pairs
"""

import sys
import struct

# ---------------------------------------------------------------------------
# Constants extracted from MAIN16.DLL
# ---------------------------------------------------------------------------

# Custom base-26 alphabet (data segment offset 0x3714)
# Excludes vowels (A,E,I,O,U) and visually ambiguous chars (0,1,9)
ALPHABET = "2BCD3FGH4JKLMN5PQRST67W8YZ"

# Hash lookup table (data segment offset 0x3674)
# 20 entries of (multiplier, divisor) as 32-bit unsigned values
# The hash: result = (mult * code) / div, using signed 32-bit arithmetic
LOOKUP_TABLE = [
    (12549, 84),  # [0]
    (521, 6516),  # [1]
    (8468, 1643),  # [2]
    (1383, 43549),  # [3]
    (6131, 4698),  # [4]
    (441, 2867),  # [5]
    (65416, 5196),  # [6]
    (1354, 35435),  # [7]
    (4680, 64),  # [8]
    (864, 54),  # [9]
    (1681, 6163),  # [10]
    (134, 8182),  # [11]
    (184, 7961),  # [12]
    (3211, 8798),  # [13]
    (43513, 5435),  # [14]
    (1646, 8161),  # [15]
    (6447, 9431),  # [16]
    (341, 9461),  # [17]
    (646, 4169),  # [18]
    (8106, 23),  # [19]
]

# Default challenge number (data segment offset 0x3666)
DEFAULT_CHALLENGE = 0x7D34  # = 32052 decimal


# ---------------------------------------------------------------------------
# Base-26 encoding/decoding (verified against func_0033_1215 / func_0033_114d)
# ---------------------------------------------------------------------------


def char_to_index(ch: str) -> int:
    """Look up character in alphabet. Returns 0-25 or -1. (func_0033_11c2)"""
    try:
        return ALPHABET.index(ch.upper())
    except ValueError:
        return -1


def decode_base26(s: str) -> int:
    """
    Decode base-26 string to number. (func_0033_1215)

    Characters are read left-to-right; first char is the least-significant
    digit with multiplier=1, each subsequent digit's multiplier grows by 26x.
    Characters not in the alphabet are silently skipped.
    """
    result = 0
    multiplier = 1
    for ch in s:
        idx = char_to_index(ch)
        if idx >= 0:
            result += idx * multiplier
            multiplier *= 26
    return result


def encode_base26(number: int) -> str:
    """
    Encode number as space-separated base-26 string. (func_0033_114d)

    Writes least-significant digit first, each char followed by a space,
    null-terminated.  Zero encodes as the first alphabet character.
    """
    if number == 0:
        return ALPHABET[0]
    chars = []
    n = number
    while n > 0:
        chars.append(ALPHABET[n % 26])
        n //= 26
    return " ".join(chars)


# ---------------------------------------------------------------------------
# Hash computation (verified against func_0033_10c2 via NE relocation records)
# ---------------------------------------------------------------------------


def _i32(x: int) -> int:
    """Interpret a Python int as a signed 32-bit value."""
    x = x & 0xFFFFFFFF
    return x - 0x100000000 if x >= 0x80000000 else x


def _idiv(a: int, b: int) -> int:
    """Signed 32-bit division with truncation toward zero (x86 idiv)."""
    if b == 0:
        raise ZeroDivisionError
    # Python's // does floor division; we need truncation toward zero
    q = abs(a) // abs(b)
    if (a < 0) != (b < 0):
        q = -q
    return q


def hash_lookup(code: int) -> int:
    """
    Compute response from challenge number. (func_0033_10c2)

    Verified via NE relocation records: the keygen dialog handler at 0x0E8C
    calls this function when the "Make Key" button is clicked.

    Assembly (segment 51, offset 0x10D4-0x1104):
        mov eax, [bp+6]           ; EAX = challenge number (32-bit)
        mov ebx, 20
        cdq
        idiv ebx                  ; EDX = code % 20
        mov cx, dx
        shl cx, 3                 ; cx *= 8 (table entry size)
        mov eax, [bx+0x3674]     ; EAX = table[idx].mult
        imul eax, [bp+6]         ; EAX *= code  (32-bit multiply, keeps low 32)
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

    Returns a 16-bit value (the hash result masked to 0xFFFF).

    The number hashed is not the decoded challenge itself. The validator
    (segment 54 of MAIN16 as HH16 loads it: 0F4F sets ds:[0x3660] to 1, and
    1126 packs the challenge for the hash routine as that tag in the high
    word over the challenge's low word), so the hash sees
    0x10000 | (challenge & 0xFFFF). Measured in the lifted engine
    (2026-11-29): for the challenge "M P 4" (5810) the hash input is
    0x116B2 and the accepted response is "M 2 J"; hashing 5810 itself gives
    "Y 4 C", which the engine refuses. Every challenge the keygen had been
    checked against ("D B T D", "P 6 T 3", "C K G 3") decodes to a number
    that already has that bit set, where the two agree.
    """
    code = hash_input(code)
    index = code % 20
    mult, div = LOOKUP_TABLE[index]

    # 32-bit signed multiply (wraps on overflow, matching x86 imul)
    product = _i32(mult * code)

    # 32-bit signed division (truncates toward zero, matching x86 idiv)
    quotient = _idiv(product, div)

    # Mask to 16 bits (matching the AND [bp-6], 0xFFFF instruction)
    return quotient & 0xFFFF


def hash_input(code: int) -> int:
    """The number the engine's hash routine receives for a decoded challenge:
    the validator's tag (1) in the high word, the challenge's low word below."""
    return (1 << 16) | (code & 0xFFFF)


# ---------------------------------------------------------------------------
# Main interface
# ---------------------------------------------------------------------------


def generate_response(challenge_code: str) -> str:
    """
    Generate the response key for a challenge code string.

    Mirrors the keygen dialog handler (func_0033_0e8c) flow:
      1. base26_to_num(challenge_code) -> number
      2. hash_lookup(number) -> response_number
      3. num_to_base26(response_number) -> response_string
    """
    code_num = decode_base26(challenge_code)
    response_num = hash_lookup(code_num)
    return encode_base26(response_num)


def main():
    print("=" * 60)
    print("Hollywood High (1996) - Unlock Key Generator")
    print("Reverse-engineered from MAIN16.DLL segment 51")
    print("=" * 60)

    print(f"\n  Alphabet: {ALPHABET}")
    print(f"  Default challenge: {DEFAULT_CHALLENGE} (0x{DEFAULT_CHALLENGE:X})")
    print(f"  Default challenge code: '{encode_base26(DEFAULT_CHALLENGE)}'")

    # Verify round-trip
    encoded = encode_base26(DEFAULT_CHALLENGE)
    decoded = decode_base26(encoded)
    assert decoded == DEFAULT_CHALLENGE, f"Round-trip failed: {decoded}"
    print(f"  Round-trip OK: {DEFAULT_CHALLENGE} -> '{encoded}' -> {decoded}")

    # Handle --all flag
    if "--all" in sys.argv:
        print(f"\n{'=' * 60}")
        print("Challenge/response pairs for all indices:\n")
        print(
            f"  {'Idx':>3s}  {'Challenge':>6s}  {'Challenge Code':>15s}  "
            f"{'Response':>6s}  {'Response Code':>15s}"
        )
        print(
            f"  {'---':>3s}  {'---------':>9s}  {'---------------':>15s}  "
            f"{'--------':>8s}  {'--------------':>15s}"
        )
        for idx in range(20):
            # Test a challenge that maps to each index
            ch = idx
            ch_code = encode_base26(ch)
            resp = hash_lookup(ch)
            resp_code = encode_base26(resp)
            print(f"  {idx:3d}  {ch:6d}  '{ch_code:13s}'  {resp:6d}  '{resp_code:13s}'")
        print()

    # Get challenge from command line or use default
    challenge = None
    for arg in sys.argv[1:]:
        if arg == "--all":
            continue
        challenge = arg.strip()
        break

    if challenge is None:
        challenge = encode_base26(DEFAULT_CHALLENGE)

    # Compute response
    code_num = decode_base26(challenge)
    hash_num = hash_input(code_num)
    response_num = hash_lookup(code_num)
    response_code = encode_base26(response_num)

    print(f"\n{'=' * 60}")
    print(f"  Challenge code:  '{challenge}'")
    print(f"  Decoded number:  {code_num} (0x{code_num:X})")
    print(f"  Hash input:      {hash_num} (0x{hash_num:X})  -- the engine's tag bit 16 over the low word")

    idx = hash_num % 20
    mult, div = LOOKUP_TABLE[idx]
    product_raw = mult * hash_num
    print(f"\n  Computation:")
    print(f"    index = {hash_num} % 20 = {idx}")
    print(f"    table[{idx}]: mult={mult}, div={div}")
    print(f"    product = {mult} * {hash_num} = {product_raw}")
    print(f"    product (i32) = {_i32(product_raw)}")
    print(
        f"    quotient = {_i32(product_raw)} // {div} = {_idiv(_i32(product_raw), div)}"
    )
    print(f"    result = {_idiv(_i32(product_raw), div)} & 0xFFFF = {response_num}")
    print(f"\n  Response code:   '{response_code}'")
    print(f"{'=' * 60}")

    return response_code


if __name__ == "__main__":
    main()
