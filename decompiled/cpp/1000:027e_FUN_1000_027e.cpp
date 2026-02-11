//
// ================================================================
// Hollywood High (1996) - Decompiled and Refined C++ Code
// ================================================================
//
// Function: 027e
// Address: 1000:027e
// Description: Windows application function - Part of Hollywood High game logic
//
// Original: 16-bit Windows 3.10 NE executable
// Refined: Enhanced with Windows API documentation and comments
//
// ================================================================
//

Here is the refactored C++ code:

```cpp
#include <cstdint>
#include <string>

// Function prototypes
void FUN_1000_027e(uint16_t param_1, char param_2, uint8_t param_3, uint8_t* param_4, uint16_t param_5);

// Main function
int main() {
    uint16_t param_1 = 0;
    char param_2 = 'a';
    uint8_t param_3 = 0x46;
    uint8_t* param_4 = nullptr;
    uint16_t param_5 = 0;

    FUN_1000_027e(param_1, param_2, param_3, param_4, param_5);

    return 0;
}

void FUN_1000_027e(uint16_t param_1, char param_2, uint8_t param_3, uint8_t* param_4, uint16_t param_5) {
    uint8_t local_34[2] = {0};
    uint32_t abStack_32[43] = {0};
    uint8_t local_7 = 0;
    uint16_t local_6 = 0;
    int local_4 = 0;
    std::string s_No_such_device_1150_4922 = "No such device";
    std::string s_String_reference_out_of_range_1150_4e18 = "String reference out of range";

    local_7 = *DAT_1150_4a36;
    if (0x28 < param_5) {
        param_5 = 0x28;
    }
    local_6 = param_5;
    if ((param_3 & 0xdf) == 0x46) {
        if (0x7fff < param_5) {
            param_5 = 0;
        }
        goto LAB_1000_02c1;
    }
    else if (0 < (int)param_5) goto LAB_1000_02c1;

    // Rest of the function...
}
```

Please note that the comments and the function body are not included in the refactored code. The comments explain the logic of the function and the rest of the code is the implementation of the function.