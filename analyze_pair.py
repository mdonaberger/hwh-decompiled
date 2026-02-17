#!/usr/bin/env python3
"""Analyze CVPP -> FFSC2 working pair"""

def char_to_val(c):
    """Convert char to base-36 value (0-35)"""
    if c.isdigit():
        return int(c)
    return ord(c.upper()) - ord('A') + 10

def key_to_number(key):
    """Convert key string to base-36 numeric value"""
    result = 0
    for c in key.upper():
        result = result * 36 + char_to_val(c)
    return result

def to_le_bytes(n):
    """Convert number to little-endian bytes"""
    return n.to_bytes((n.bit_length() + 7) // 8, 'little')

# Known working pair
secret_str = "CVPP"
response_str = "FFSC2"

print("="*70)
print(f"ANALYZING PAIR: {secret_str} → {response_str}")
print("="*70)

# 1. Convert to numeric values
secret = key_to_number(secret_str)
response = key_to_number(response_str)

print(f"\nSecret (CVPP):")
print(f"  String: {secret_str}")
print(f"  Base-36 numeric: {secret}")
print(f"  Hex: 0x{secret:08X}")

print(f"\nResponse (FFSC2):")
print(f"  String: {response_str}")
print(f"  Base-36 numeric: {response}")
print(f"  Hex: 0x{response:08X}")

# 2. Compute modulus operations
print("\n" + "="*70)
print("MODULUS ANALYSIS")
print("="*70)

mod_values = [15499, 65536, 1679616]

print(f"\nSecret % N:")
for n in mod_values:
    print(f"  {secret} % {n:8d} = {secret % n}")

print(f"\nResponse % N:")
for n in mod_values:
    print(f"  {response} % {n:8d} = {response % n}")

# 3. Try secret * multiplier = response
print("\n" + "="*70)
print("MULTIPLIER ANALYSIS: secret * multiplier = response")
print("="*70)

if secret != 0:
    exact_multiplier = response / secret
    print(f"\nExact multiplier: {exact_multiplier:.10f}")
    print(f"  Rounded: {round(exact_multiplier)}")
    print(f"  Is integer? {exact_multiplier == int(exact_multiplier)}")

    if exact_multiplier == int(exact_multiplier):
        print(f"\n  ✓ PERFECT MATCH! {secret} * {int(exact_multiplier)} = {secret * int(exact_multiplier)}")
    else:
        print(f"\n  No exact integer multiplier found")

        # Try nearby integer multipliers
        for m in [round(exact_multiplier)-2, round(exact_multiplier)-1,
                   round(exact_multiplier), round(exact_multiplier)+1, round(exact_multiplier)+2]:
            if m > 0:
                print(f"  Trying {secret} * {m} = {secret * m} (diff: {secret * m - response})")
else:
    print("\n  Secret is 0, cannot compute multiplier")

# 4. Analyze byte patterns - little-endian
print("\n" + "="*70)
print("BYTE PATTERN ANALYSIS (little-endian)")
print("="*70)

secret_bytes = to_le_bytes(secret)
response_bytes = to_le_bytes(response)

print(f"\nSecret (CVPP) as little-endian bytes:")
print(f"  {secret_bytes.hex().upper()}")
print(f"  {[hex(b) for b in secret_bytes]}")

print(f"\nResponse (FFSC2) as little-endian bytes:")
print(f"  {response_bytes.hex().upper()}")
print(f"  {[hex(b) for b in response_bytes]}")

# ASCII representation
print(f"\nASCII representation:")
print(f"  Secret:  {[ord(c) for c in secret_str]}")
print(f"  Response: {[ord(c) for c in response_str]}")

# 5. Try secret + offset = response for various offsets
print("\n" + "="*70)
print("OFFSET ANALYSIS: secret + offset = response")
print("="*70)

offset = response - secret
print(f"\nExact offset: {offset}")
print(f"  {secret} + {offset} = {response}")

# Try various common offsets
test_offsets = [0, 1, 10, 100, 1000, 4932, 15499, 65536, 1679616]
print(f"\nTesting various offsets:")
for off in test_offsets:
    result = secret + off
    diff = result - response
    print(f"  {secret} + {off:8d} = {result:10d} (diff from response: {diff})")

# 6. Try (secret % N) + offset = response for various N
print("\n" + "="*70)
print("MODULUS + OFFSET ANALYSIS: (secret % N) + offset = response")
print("="*70)

mod_ns = [10, 36, 100, 1000, 3636, 4932, 65536, 15499, 1679616]
print(f"\nTrying various N values:")
for n in mod_ns:
    secret_mod = secret % n
    needed_offset = response - secret_mod
    result = secret_mod + needed_offset
    print(f"  N={n:8d}: ({secret} % {n}) + {needed_offset} = {result}")
    if result == response:
        print(f"    ✓ MATCH!")

print("\n" + "="*70)
print("ANALYSIS COMPLETE")
print("="*70)
