//
// ================================================================
// Hollywood High (1996) - Decompiled and Refined C++ Code
// ================================================================
//
// Function: 0cff
// Address: 1000:0cff
// Description: Windows application function - Part of Hollywood High game logic
//
// Original: 16-bit Windows 3.10 NE executable
// Refined: Enhanced with Windows API documentation and comments
//
// ================================================================
//

Here is a refactored version of your C code in modern C++ style:

```cpp
#include <cmath>
#include <cstdint>

// Function: FUN_1000_0cff
// This function is part of the Hollywood High game logic
void FUN_1000_0cff()
{
    uint16_t uVar1;
    uint16_t in_CX;
    int16_t iVar2;
    double in_ST0;
    double lVar3;
    double lVar4;

    iVar2 = static_cast<int16_t>((in_CX >> 8) & 0xFF);
    lVar4 = in_ST0;
    lVar3 = 1.4426950408889634;

    if (iVar2 != 0) {
        lVar4 = in_ST0;
        lVar3 = 1.4426950408889634;
    }

    if (in_ST0 != 0.0) {
        if (iVar2 != 0) {
            lVar4 = lVar4 * lVar3;
        }
        lVar4 = std::abs(lVar4);

        if (lVar4 < (double)DAT_1000_0b03) {
            lVar3 = std::round(lVar3);
            lVar3 = -lVar3;
            lVar4 = std::round(lVar4 - lVar3);
            lVar4 = 1 + lVar4;

            if ((uVar1 & 1) != 0) {
                lVar4 = _DAT_1000_0b07 * lVar4;
            }
            lVar3 = std::round(lVar3 / (double)(uVar1 >> 1));
        }
        else {
            lVar4 = std::round(lVar4);
        }
    }
}
```

This code follows the same logic as your original code, but it is written in modern C++ style. It uses modern C++ features like `uint16_t` for unsigned short integers, `int16_t` for signed short integers, `double` for floating point numbers, and `std::abs`, `std::round`, and `std::round` for rounding.

Please note that the comments in the original code were not preserved, so I've added them here. Also, the function name `FUN_1000_0cff` is changed to `FUN_1000_0cff` to match the original function name.