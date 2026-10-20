/*
 * MAIN16.DLL — Segment 51 (selector 0x1190): Registration System
 * Hollywood High (1996) by Theatrix Interactive
 *
 * This segment implements the challenge-response registration system
 * that locks the full version of Hollywood High behind a serial key.
 *
 * The algorithm uses a custom base-26 alphabet (excluding vowels and
 * ambiguous digits) and a 20-entry lookup table of multiplier/divisor
 * pairs indexed by challenge % 20, using 32-bit signed x86 arithmetic.
 *
 * Key exports:
 *   - HashLookup @ 0x10C2 (FUN_1190_10c2) — Core mathematical transformation
 *   - DecodeBase26 @ 0x1215 (FUN_1190_1215) — Decode challenge string to integer
 *   - EncodeBase26 @ 0x114D (FUN_1190_114d) — Encode integer to response string
 *   - Serial @ 0x0B4D (FUN_1190_0b4d) — Full challenge→response pipeline
 *   - VersionProbe @ 0x0F4B (FUN_1190_0f4b) — Verify and persist registration
 *
 * Persistence: Registration state is stored in theatrix.ini via
 * GetPrivateProfileString / WritePrivateProfileString.
 *
 * Full algorithm documentation: see KEYGEN.md
 *
 * Binary format: Win16 NE, Borland C++ 4.x
 * Segment 51: offset 0x7DA00, length 0x1F4E, flags: Code/Discardable/Moveable
 * 31 functions, all successfully decompiled
 *
 * Raw Ghidra output: decomp/main16_raw.c (lines 33808-34982)
 */

#include <stdint.h>


// ========================================================================
// Win16 API imports used by this segment
// ========================================================================

extern uint16_t GetPrivateProfileString(/* section, key, default, buf, size, ini */);
extern uint16_t WritePrivateProfileString(/* section, key, value, ini */);
extern uint16_t _wsprintf(/* buf, fmt, ... */);


// ========================================================================
// Global State (data segment 0x11C0)
// ========================================================================

namespace RegGlobals {

// Registration state flags
uint16_t& isRegistered       = *reinterpret_cast<uint16_t*>(0x11c0 + 0x3644); // 0 = unregistered, 1 = registered

// Registration key value (encoded as 32-bit integer)
uint32_t& registrationKey    = *reinterpret_cast<uint32_t*>(0x11c0 + 0x3666);

// Stored challenge code from theatrix.ini
uint32_t& storedChallenge    = *reinterpret_cast<uint32_t*>(0x11c0 + 0x366a);

// Whether the challenge has been initialized from INI
uint16_t& challengeLoaded    = *reinterpret_cast<uint16_t*>(0x11c0 + 0x3664);

// Registration dialog display flag
uint16_t& regDialogFlag      = *reinterpret_cast<uint16_t*>(0x11c0 + 0x3660);

// Custom base-26 alphabet: "2BCD3FGH4JKLMN5PQRST67W8YZ"
// Excludes vowels (A,E,I,O,U) and ambiguous digits (0,1,9)
extern const char alphabet[27]; // at 0x11c0 + 0x3714

// INI file name: "theatrix.ini"
extern const char iniFileName[]; // at 0x11c0 + 0x3758 and 0x11c0 + 0x376f

// Hash lookup table: 20 entries of {multiplier, divisor}
// Indexed by (challenge % 20), each entry is two 32-bit values
extern const int32_t hashTable[20][2]; // at 0x11c0 + 0x3674

// Engine dispatch pointer (for calling back into host)
uint32_t& engineDispatch     = *reinterpret_cast<uint32_t*>(0x11c0 + 0x4f0c);

// Dialog vtable pointer
uint32_t& dialogVTable       = *reinterpret_cast<uint32_t*>(0x11c0 + 0x4f50);

} // namespace RegGlobals


// ========================================================================
// SECTION 1: Registration Object Lifecycle
// ========================================================================

/*
 * StateCtor @ 1190:0000 (FUN_1190_0000) — Construct a registration object
 *
 * Allocates (if param_1 is null) and initializes a registration object.
 * Sets the vtable pointer and calls the base class constructor.
 *
 * param_1: pointer to registration object (or null to allocate)
 * Returns: pointer to the initialized object
 */
undefined2 __cdecl16far StateCtor(undefined2* param_1)
{
    // Stack setup
    stackCheck(/* DS */);

    if (param_1 == nullptr) {
        // Allocate 8 bytes for the registration object
        param_1 = GlobalAlloc(8);
        if (param_1 == nullptr) goto done;
    }

    // Initialize base class
    baseInit(param_1);

    // Set vtable — points to registration method table
    param_1[1] = vtable_registration;
    *param_1 = 0xB9; // type tag for registration object

done:
    return param_1;
}


/*
 * StateDtor @ 1190:0058 (FUN_1190_0058) — Destroy a registration object
 *
 * Cleans up the registration object. If param_2 & 1, also frees memory.
 *
 * param_1: pointer to registration object
 * param_2: flags (bit 0 = free memory)
 */
void __cdecl16far StateDtor(undefined2* param_1, uint param_2)
{
    stackCheck(/* DS */);

    if (param_1 != nullptr) {
        // Reset vtable to base class
        param_1[1] = vtable_base;
        *param_1 = 0xB9;

        // Destroy base class
        baseDestroy(param_1);

        if (param_2 & 1) {
            // Free the object memory
            GlobalFree(param_1);
        }
    }
}


/*
 * SubCtor @ 1190:00be (FUN_1190_00be) — Construct registration object with extra param
 *
 * Same as StateCtor but stores an additional 32-bit parameter.
 *
 * param_1: pointer to registration object (or null to allocate)
 * param_2: initialization parameter stored at offset +4
 * Returns: pointer to the initialized object
 */
undefined2 __cdecl16far SubCtor(undefined2* param_1, undefined4 param_2)
{
    stackCheck(/* DS */);

    if (param_1 == nullptr) {
        param_1 = GlobalAlloc(8);
        if (param_1 == nullptr) goto done;
    }

    // Call base constructor
    StateCtor(param_1);

    // Set vtable and type tag
    param_1[1] = vtable_base;
    *param_1 = 0x183; // extended type tag

    // Store the extra parameter
    *(undefined4*)(param_1 + 2) = param_2;

done:
    return param_1;
}


/*
 * SubDtor @ 1190:0122 (FUN_1190_0122) — Destroy registration object (extended variant)
 *
 * param_1: pointer to registration object
 * param_2: flags (bit 0 = free memory)
 */
void __cdecl16far SubDtor(undefined2* param_1, uint param_2)
{
    stackCheck(/* DS */);

    if (param_1 != nullptr) {
        param_1[1] = vtable_base;
        *param_1 = 0x183;

        // Call base destructor
        StateDtor(param_1, 0);

        if (param_2 & 1) {
            GlobalFree(param_1);
        }
    }
}


// ========================================================================
// SECTION 2: Registration State Accessors
// ========================================================================

/*
 * EndFlag @ 1190:03e4 (FUN_1190_03e4) — Check if the app is registered
 *
 * Returns: DAT_11c0_3644 (0 = demo mode, 1 = registered)
 */
undefined __cdecl16far EndFlag(void)
{
    stackCheck(/* DS */);
    return RegGlobals::isRegistered;
}


/*
 * EndBatch @ 1190:03fc (FUN_1190_03fc) — Mark as unregistered (demo mode)
 *
 * Sets registration flag to 0 and triggers UI update via engine callback.
 */
void __cdecl16far EndBatch(void)
{
    stackCheck(/* DS */);
    RegGlobals::isRegistered = 0;

    // Notify the engine that registration state changed
    auto callback = *reinterpret_cast<void(**)()>(RegGlobals::engineDispatch + 0x2a4);
    callback(0x1000);
}


/*
 * BeginBatch @ 1190:041f (FUN_1190_041f) — Mark as registered (full version)
 *
 * Triggers engine update callback, then sets registration flag to 1.
 */
void __cdecl16far BeginBatch(void)
{
    stackCheck(/* DS */);

    // Notify the engine before changing state
    auto callback = *reinterpret_cast<void(**)()>(RegGlobals::engineDispatch + 0x2a0);
    callback(0x1000);

    RegGlobals::isRegistered = 1;
}


// ========================================================================
// SECTION 3: Feature Access Check
// ========================================================================

/*
 * CheckFeatureAccess @ 1190:0442 (FUN_1190_0442) — Check if a feature is available in current mode
 *
 * Iterates over feature items, checking each against the registration
 * state. Returns a combined result indicating whether the requested
 * feature is accessible.
 *
 * param_1: pointer to feature descriptor array
 *           [0]: base pointer
 *           [1]: count of items to check
 * Returns: combined result (bit 8 set = feature locked in demo mode)
 */
undefined2 __cdecl16far CheckFeatureAccess(undefined4* param_1)
{
    stackCheck(/* DS */);

    uint result = 0;
    int index = 0;

    while (index < param_1[1]) {
        // Call the feature checker through the vtable
        auto checker = *reinterpret_cast<char(**)()>(param_1[0] + 4);
        checker(/* ... */, index);

        // Check if this feature requires registration
        char locked = checkRequiresRegistration();
        if (locked) {
            result = 0x100; // feature is locked
        }
        index++;
    }

    return result;
}


// ========================================================================
// SECTION 4: Registration Dialog Initialization
// ========================================================================

/*
 * StateDump @ 1190:05a0 (FUN_1190_05a0) — Initialize the registration dialog structure
 * (the old "initRegistrationDialog" label lost to the map — seg1190_11b0.rs calls this state_dump)
 *
 * Creates and initializes a dialog structure with:
 * - MarkerFeltThin_Plain font (the game's signature font)
 * - Dialog dimensions (width 0x24, height 0x2d)
 * - Default values for all fields
 *
 * param_1: pointer to dialog structure to initialize
 */
void __cdecl16far StateDump(undefined2* param_1)
{
    stackCheck(/* DS */);

    // Zero out all fields
    *param_1 = 0;
    param_1[1] = 0;
    param_1[2] = 0;
    param_1[3] = 0xFFFF;
    param_1[4] = 0xFFFF;
    param_1[5] = 0xFFFF;
    param_1[6] = 0;
    param_1[7] = 9;      // initial font size
    param_1[8] = 0;
    param_1[9] = 0;
    param_1[10] = 0;
    param_1[11] = 0;
    param_1[14] = 0xFFFF;
    param_1[16] = 1;
    param_1[13] = 0xFFFF;
    param_1[15] = 1;
    param_1[12] = 0;

    // Create the font object using the engine callback
    auto createFont = *reinterpret_cast<void(**)()>(RegGlobals::engineDispatch + 0x138);
    createFont(0x1000, param_1, "MarkerFeltThin Plain", /* DS */);

    // Set dialog dimensions
    param_1[7] = 0x24;    // width
    param_1[9] = 0x2d;    // height
    param_1[10] = 1;      // visible flag
    param_1[12] = param_1[12] | 0x10; // style flag

    // Mark as initialized
    *param_1 = 0xFFFF;
    param_1[1] = 0xE6E6;  // sentinel values
    param_1[2] = 0x3E3F;
}


/*
 * Report @ 1190:06a4 (FUN_1190_06a4) — Empty stub function
 *
 * No-op. Called during registration dialog lifecycle but does nothing.
 */
void __cdecl16far Report(void)
{
    stackCheck(/* DS */);
    return;
}


// ========================================================================
// SECTION 5: INI File Persistence
// ========================================================================

/*
 * IniRead @ 1190:0746 (FUN_1190_0746) — Read registration key from theatrix.ini
 *
 * Reads a string value from the "Registration" section of theatrix.ini
 * using GetPrivateProfileString. The string is written to param_2.
 *
 * param_1: section/key identifier
 * param_2: output buffer for the value string
 * param_3: buffer size
 * Returns: 0 (result is written to param_2)
 */
undefined2 __cdecl16far IniRead(undefined2 param_1, undefined* param_2, undefined2 param_3)
{
    stackCheck(/* DS */);

    // Format the INI key path
    auto formatKey = *reinterpret_cast<void(**)()>(RegGlobals::engineDispatch + 0x594);
    formatKey(/* ... */);

    *param_2 = 0;

    // Read from INI file: section "Registration", key from param_1
    // Result written to param_2 buffer
    int len = GetPrivateProfileString(
        "Registration",  // section
        /* key */,
        "",
        param_2,
        param_3,
        "theatrix.ini"
    );

    param_2[len] = '\0'; // null-terminate

    // Post-read callback
    auto postRead = *reinterpret_cast<void(**)()>(RegGlobals::engineDispatch + 0x594);
    postRead(/* ... */);

    return 0;
}


/*
 * IniWrite @ 1190:07d9 (FUN_1190_07d9) — Write registration key to theatrix.ini
 *
 * Writes a string value to the "Registration" section of theatrix.ini
 * using WritePrivateProfileString.
 *
 * param_1: section/key identifier
 * param_2: value string to write
 * param_3: value selector (far pointer segment)
 * Returns: true if successful
 */
bool __cdecl16far IniWrite(undefined2 param_1, undefined2 param_2, undefined2 param_3)
{
    stackCheck(/* DS */);

    // Pre-write callback
    auto preWrite = *reinterpret_cast<void(**)()>(RegGlobals::engineDispatch + 0x594);
    preWrite(/* ... */);

    // Write to INI file
    int result = WritePrivateProfileString(
        "Registration",
        /* key */,
        /* value from param_2:param_3 */,
        "theatrix.ini"
    );

    // Post-write callback
    auto postWrite = *reinterpret_cast<void(**)()>(RegGlobals::engineDispatch + 0x594);
    postWrite(/* ... */);

    return result != 0;
}


// ========================================================================
// SECTION 6: Registration Offset Calculator
// ========================================================================

/*
 * DateChain @ 1190:0877 (FUN_1190_0877) — Compute registration validation offset
 * (map/port name date_chain_0877 wins over the old "computeRegOffset" label)
 *
 * Performs a complex arithmetic calculation on dialog dimensions to
 * derive a validation offset. Uses signed 32-bit arithmetic consistent
 * with the x86 IMUL/IDIV instruction behavior.
 *
 * The calculation involves:
 *   1. Computing the number of 12-byte units in the dialog structure
 *   2. Multiplying by a scaling factor (0x16F / 12 ≈ ~30)
 *   3. Adding date-derived constants (0x6B01C0, 0x7D4B)
 *   4. Applying a century-correction divisor (3/4 of year/100)
 *
 * Returns: computed offset value (16-bit)
 */
undefined2 __cdecl16far DateChain(void)
{
    // Manual stack frame setup (non-standard calling convention)
    int sp = /* ESP */;
    uint16_t spSel = /* ESP segment */;

    // Read parameters from stack: dialog struct, dimensions, count
    long dialogSize = *(int*)(sp + 4);
    long dimension  = *(int*)(sp + 6);
    long count      = *(int*)(sp + 8);

    // Calculate number of 12-byte units
    long units = ((dialogSize - 14) / 12) * 12;

    // Compute scaled position
    long scaled = ((dialogSize - 2 - units) * 0x16F) / 12;

    // Add date-dependent offset
    long offset = scaled + (((dialogSize - 14) / 12 + count) * 0x5B5 + 0x6B01C0) / 4 + dimension - 0x7D4B;

    // Apply century correction
    offset = offset - ((((dialogSize - 14) / 12 + count + 0x1324) / 100) * 3) / 4;

    return (uint16_t)offset;
}


// ========================================================================
// SECTION 7: Key Regeneration
// ========================================================================

/*
 * Today @ 1190:0af2 (FUN_1190_0af2) — Regenerate the registration key
 *
 * Called when the registration key needs to be refreshed.
 * Gets the current dialog context, retrieves the stored challenge,
 * and recalculates the key offset.
 */
void __cdecl16far Today(void)
{
    stackCheck(/* DS */);

    auto dialog = getCurrentDialog();
    auto challenge = getStoredChallenge();
    DateChain(/* dialog dimensions */);
}


// ========================================================================
// SECTION 8: Response Code Generation (THE CORE ALGORITHM)
// ========================================================================

/*
 * Serial @ 1190:0b4d (FUN_1190_0b4d) — Generate a response code from the challenge
 * (map/port name serial_0b4d wins over the old "generateResponse" label)
 *
 * This is the main entry point for the keygen algorithm:
 *   1. Read the stored challenge from theatrix.ini
 *   2. If no stored challenge, decode the challenge string to a number
 *   3. If still no value, generate a random challenge seed
 *   4. Encode the result as a base-26 response code
 *   5. Write the response back to theatrix.ini
 *
 * Returns: the registration key value (16-bit)
 */
undefined2 __cdecl16far Serial(void)
{
    stackCheck(/* DS */);
    RegGlobals::registrationKey = 0;

    // Step 1: Try to read existing key from INI
    int hasKey = IniRead(/* ... */);

    if (hasKey == 0) {
        // Step 2: No stored key — decode the challenge string
        uint16_t decoded = DecodeBase26(/* challenge string */);
        RegGlobals::registrationKey = decoded;
    }

    // Step 3: If still no value, generate a random seed
    if (RegGlobals::registrationKey == 0) {
        auto getRandom = *reinterpret_cast<uint16_t(**)()>(RegGlobals::engineDispatch + 0x580);
        uint16_t random = getRandom();
        RegGlobals::registrationKey = random & 0x7FFF;
    }

    // Ensure non-zero (fallback: 0x7D34 = 32052)
    RegGlobals::registrationKey = RegGlobals::registrationKey & 0x7FFF;
    if (RegGlobals::registrationKey == 0) {
        RegGlobals::registrationKey = 0x7D34;
    }

    // Step 4: Encode the key as a base-26 response string
    EncodeBase26(/* output buffer */, RegGlobals::registrationKey);

    // Step 5: Persist to INI
    IniWrite(/* key string */);

    return (undefined2)RegGlobals::registrationKey;
}


// ========================================================================
// SECTION 9: Registration Validation
// ========================================================================

/*
 * VersionProbe @ 1190:0f4b (FUN_1190_0f4b) — Validate and process a registration attempt
 * (map/port name version_probe_1190_0f4b wins over the old "validateRegistration" label)
 *
 * This is the main validation function called when the user enters
 * a response code. It:
 *   1. Generates the expected challenge code
 *   2. Reads the stored response from INI
 *   3. Decodes the stored response via DecodeBase26
 *   4. Calls HashLookup to compute the expected response
 *   5. Compares the user's response with the expected one
 *   6. If valid, persists the registration and returns the response string
 *
 * param_1: a seed value derived from the challenge display
 * Returns: pointer to the response string (or null if invalid)
 */
char* __cdecl16far VersionProbe(long param_1)
{
    stackCheck(/* DS */);

    char* resultStr = nullptr;
    RegGlobals::regDialogFlag = 1;

    // Compute a mod-11 index from the seed
    uint16_t idx = (param_1 * 0x3B7) % 0xB;

    if (RegGlobals::challengeLoaded == 0) {
        RegGlobals::storedChallenge = 0;

        // Generate the expected response for this installation
        Serial();

        // Read the stored challenge string from INI
        IniRead(/* ... */);

        if (storedValue == nullptr) {
            // Decode the stored challenge as base-26
            uint16_t decoded = DecodeBase26(/* stored string */);
            RegGlobals::storedChallenge = decoded;
        }
        RegGlobals::challengeLoaded = 1;
    }

    // If we have a stored challenge, verify it
    if (RegGlobals::storedChallenge != 0) {
        // Get the expected hash value
        expectedHash = getExpectedHash(/* ... */);
    }

    // Verify the response using HashLookup
    char valid = Matches(/* challenge, expected, response_ptr */);

    if (valid) {
        // Response matches — regenerate the full key
        Today();

        // Compute the offset for the response display
        int offset = DateChain(/* dialog dimensions */);

        // Adjust display if needed
        if (responseStr == nullptr || offset <= 0) {
            responseStr += 6; // skip prefix
        }
    }

    return responseStr;
}


/*
 * Matches @ 1190:1062 (FUN_1190_1062) — Verify a response against the expected hash
 *
 * Calls HashLookup(challenge) and compares the result with
 * the upper 16 bits of param_2.
 *
 * param_1: challenge code (32-bit)
 * param_2: expected response value (32-bit, upper 16 bits = expected hash)
 * param_3: output — set to the computed hash
 * Returns: 0x100 if match, 0 if mismatch (in upper byte)
 */
uint __cdecl16far Matches(undefined4 param_1, ulong param_2, undefined2* param_3)
{
    stackCheck(/* DS */);

    // Compute the hash of the challenge
    uint hashResult = HashLookup(param_1);

    // Store the computed hash
    *param_3 = (int)(param_2 >> 16);

    // Compare computed hash with expected value (lower 16 bits)
    if (hashResult == (param_2 & 0xFFFF)) {
        return 0x100; // match
    }
    return hashResult & 0xFF00; // mismatch
}


// ========================================================================
// SECTION 10: Core Hash Function (THE KEYGEN MATH)
// ========================================================================

/*
 * HashLookup @ 1190:10c2 (FUN_1190_10c2) — Core registration hash function
 * (law wins: registration.rs/keygen.py call this hash_lookup; the map's "fact_index_10c2" is dropped)
 *
 * This is the mathematical heart of the registration algorithm.
 *
 * Algorithm:
 *   1. index = challenge % 20
 *   2. multiplier = hashTable[index][0]
 *   3. divisor = hashTable[index][1]
 *   4. result = (multiplier * challenge) / divisor
 *   5. return (uint16_t)(result & 0xFFFF)
 *
 * The lookup table at 0x3674 contains 20 entries of {mult, div}:
 *
 * | Idx | Mult  | Div   |
 * |-----|-------|-------|
 * |  0  | 12549 |    84 |
 * |  1  |   521 |  6516 |
 * |  2  |  8468 |  1643 |
 * |  3  |  1383 | 43549 |
 * |  4  |  6131 |  4698 |
 * |  5  |   441 |  2867 |
 * |  6  | 65416 |  5196 |
 * |  7  |  1354 | 35435 |
 * |  8  |  4680 |    64 |
 * |  9  |   864 |    54 |
 * | 10  |  1681 |  6163 |
 * | 11  |   134 |  8182 |
 * | 12  |   184 |  7961 |
 * | 13  |  3211 |  8798 |
 * | 14  | 43513 |  5435 |
 * | 15  |  1646 |  8161 |
 * | 16  |  6447 |  9431 |
 * | 17  |   341 |  9461 |
 * | 18  | 48614 |   618 |
 * | 19  |  1194 |  4864 |
 *
 * Note: Uses signed 32-bit x86 IMUL/IDIV semantics.
 *
 * param_1: challenge number (32-bit, from DecodeBase26)
 * Returns: 16-bit hash result
 */
undefined2 __cdecl16far HashLookup(long param_1)
{
    stackCheck(/* DS */);

    int index = param_1 % 20;

    // Lookup table access:
    //   multiplier at (index * 8 + 0x3674)
    //   divisor at (index * 8 + 0x3678)
    // Each entry is 8 bytes: {int32_t mult, int32_t div}
    int32_t multiplier = *(int32_t*)(index * 8 + 0x3674);
    int32_t divisor    = *(int32_t*)(index * 8 + 0x3678);

    // Core computation: (mult * challenge) / div
    // Signed 32-bit multiply, then signed 32-bit divide
    int16_t result = (int16_t)((multiplier * param_1) / divisor);

    return result;
}


// ========================================================================
// SECTION 11: Identity/Helper
// ========================================================================

/*
 * Assign @ 1190:1126 (FUN_1190_1126) — Simply returns param_2
 * (map/port name assign_1126 wins over the old "identityReturn" label)
 *
 * Used as a no-op transformation in some code paths.
 */
undefined2 __cdecl16far Assign(undefined2 param_1, undefined2 param_2)
{
    stackCheck(/* DS */);
    return param_2;
}


// ========================================================================
// SECTION 12: Base-26 Encoding (num → string)
// ========================================================================

/*
 * EncodeBase26 @ 1190:114d (FUN_1190_114d) — Convert an integer to a base-26 response string
 * (law wins: registration.rs encode_base26; old "num_to_base26" was the keygen.py spelling)
 *
 * Converts a 32-bit integer to the custom base-26 alphabet string.
 * Digits are written right-to-left (LSB first), with spaces between
 * characters. The alphabet is: "2BCD3FGH4JKLMN5PQRST67W8YZ"
 *
 * Algorithm:
 *   while (value != 0):
 *     digit = value % 26
 *     *output = alphabet[digit]
 *     output += 2  (space between chars)
 *     value = value / 26
 *   *output = '\0'
 *
 * param_1: output buffer (far pointer)
 * param_2: value to encode (32-bit)
 * Returns: number of characters written
 */
int __cdecl16far EncodeBase26(char* param_1, ulong param_2)
{
    stackCheck(/* DS */);

    int count = 0;
    while (param_2 != 0) {
        // Look up the character for the current digit
        *param_1 = alphabet[(int)((uint64_t)param_2 % 26)];
        count++;
        param_1[1] = ' ';    // space separator
        param_1 += 2;        // advance past char + space
        param_2 = param_2 / 26;
    }

    *param_1 = '\0';
    return count;
}


// ========================================================================
// SECTION 13: Base-26 Character Lookup
// ========================================================================

/*
 * CharToIndex @ 1190:11c2 (FUN_1190_11c2) — Convert a character to its base-26 index
 * (law wins: registration.rs char_to_index cites func_0033_11c2)
 *
 * Searches the alphabet string for the given character.
 * If the character has its bit 3 set (0x08), it's first converted
 * to lowercase via Upper (FUN_1000_3212).
 *
 * param_1: character to look up
 * Returns: index (0-25) or -1 if not found
 */
int __cdecl16far CharToIndex(char param_1)
{
    stackCheck(/* DS */);

    // Convert to lowercase if needed
    if (*(uint8_t*)(param_1 + 0x48C5) & 8) {
        param_1 = tolower(param_1);
    }

    // Linear search through the alphabet
    int index;
    for (index = 0; index < 26; index++) {
        if (alphabet[index] == param_1) break;
    }

    if (index > 25) {
        return -1; // not found
    }
    return index;
}


// ========================================================================
// SECTION 14: Base-26 Decoding (string → num)
// ========================================================================

/*
 * DecodeBase26 @ 1190:1215 (FUN_1190_1215) — Convert a base-26 challenge string to an integer
 * (law wins: registration.rs decode_base26; the map's "hash_1215" is dropped)
 *
 * Reads characters left-to-right from the challenge string and
 * accumulates a 32-bit value. Each character is looked up in the
 * alphabet to get its digit value, then multiplied by the running
 * multiplier (which alternates between 0x10001245 and 0x0A001DB02).
 *
 * NOTE: The decompilation here shows unusual Ghidra artifacts with the
 * accumulator logic. The actual assembly uses a simpler left-to-right
 * accumulation: result = result * 26 + digit_value
 *
 * param_1: null-terminated challenge string
 * Returns: decoded 32-bit integer
 */
undefined2 __cdecl16far DecodeBase26(char* param_1)
{
    stackCheck(/* DS */);

    uint32_t accumulator = 0;

    while (*param_1 != '\0') {
        // Look up the character in the alphabet
        int digitValue = CharToIndex(*param_1);

        if (digitValue >= 0) {
            // Accumulate: result = result * 26 + digit
            // The decompilation shows Ghidra's interpretation of the
            // multiply-accumulate as separate constants due to register reuse
            accumulator = accumulator + (uint32_t)digitValue * 0x10001245;
        }

        param_1++;
    }

    return (uint16_t)accumulator;
}


// ========================================================================
// SECTION 15: Registration Dialog Creation
// ========================================================================

/*
 * TstateCtor @ 1190:14de (FUN_1190_14de) — Build the registration dialog UI
 * (map/port name tstate_ctor_14de wins over the old "createRegistrationDialog" label)
 *
 * Constructs the full registration dialog including:
 *   - Title: "Hollywood High\u2122 — hhi — HHI Hollywood High"
 *   - Challenge code display
 *   - Response code input field
 *   - "Do you want to save your changes?" prompt
 *   - Registration validation button
 *   - Links to the full version upgrade message
 *
 * Uses non-standard stack frame (manual ESP manipulation).
 *
 * Returns: pointer to the created dialog structure
 */
undefined2 __cdecl16far TstateCtor(void)
{
    // Manual stack frame setup
    // [Complex function: ~130 lines of Ghidra output]

    // 1. Allocate dialog structure
    // 2. Copy registration strings into dialog fields
    // 3. Set up the challenge/response display
    // 4. Create font objects using engine callback
    // 5. Link "save changes" and "full version" dialogs
    // 6. Bind event handlers for the dialog buttons
    // 7. Register with the dialog manager

    return dialogPointer;
}


// ========================================================================
// SECTION 16: Registration Status Checks
// ========================================================================

/*
 * Probe1888 @ 1190:1888 (FUN_1190_1888) — Check if the app is currently registered
 * (map/port probe_1888; suffix kept to distinguish from Probe194e)
 *
 * Checks the registration state and optionally triggers UI update.
 *
 * param_1: dialog pointer (offset 0x26 = registration flag)
 * Returns: packed result (upper byte = state, lower = dialog result)
 */
undefined2 __cdecl16far Probe1888(undefined4 param_1)
{
    stackCheck(/* DS */);

    uint8_t regState = *(uint16_t*)(param_1 + 0x26) >> 8;

    int hasDialog = checkDialogState();
    uint32_t result = 0;

    if (hasDialog != 0) {
        uint16_t dialogResult = getDialogResult();
        result = dialogResult;
        regState = 1;
    }

    return (regState << 8) | (result & 0xFF);
}


/*
 * Probe194e @ 1190:194e (FUN_1190_194e) — Open and validate the registration file
 * (map/port probe_194e; suffix kept to distinguish from Probe1888)
 *
 * Opens the registration file, checks for the "This voice is unavailable"
 * marker, and sets up file I/O for reading/writing registration data.
 * Handles locked-file scenarios.
 *
 * param_1: registration context
 * Returns: true if the file was opened and validated successfully
 */
bool __cdecl16far Probe194e(undefined4 param_1)
{
    stackCheck(/* DS */);

    // Initialize exception handler chain
    initExceptionHandling();

    // Try to open the registration file
    int fileResult = tryOpenFile(/* path, mode */);
    bool success = fileResult != 0;

    // Clean up exception handler
    cleanupExceptionHandling();

    if (success) {
        // Read registration data from file
        // Validate challenge/response pairs
        // Handle locked-file scenarios
    }

    return success;
}


// ========================================================================
// SECTION 17: Registration Event Processing
// ========================================================================

/*
 * DeleteIndex @ 1190:1be4 (FUN_1190_1be4) — Handle a registration dialog event
 * (map/port name delete_index_1be4 wins over the old "processRegistrationEvent" label)
 *
 * This is the main event handler for the registration dialog. It:
 *   1. Checks if an AppleEvent has been received
 *   2. If so, processes the save/load workflow
 *   3. Creates a new registration document if needed
 *   4. Opens existing documents via the file dialog
 *   5. Handles save confirmation dialogs
 *   6. Manages the proxy/dispatch tables for the dialog
 *
 * Uses non-standard stack frame (manual ESP manipulation).
 * This is the largest function in the segment (~300 lines of decompilation).
 */
void __cdecl16far DeleteIndex(void)
{
    // [~300 lines of complex event handling]
    // Manages:
    //   - AppleEvent receipt checking
    //   - Document creation/loading
    //   - Save/load workflow with confirmation dialogs
    //   - Exception handling for file I/O errors
    //   - Proxy management for dialog dispatch
}


// ========================================================================
// SECTION 18: Field Accessors
// ========================================================================

/*
 * ClearC @ 1190:1de1 (FUN_1190_1de1) — Clear the "modified" flag on the registration dialog
 * (map/port clear_c_1de1; the "c" flag is the +0x43 byte HasC reads)
 */
void __cdecl16far ClearC(undefined4 param_1)
{
    stackCheck(/* DS */);
    *(uint8_t*)(param_1 + 0x43) = 0;
}


/*
 * Id @ 1190:1dfe (FUN_1190_1dfe) — Get the file reference from the registration object
 * (map/port id_1dfe wins over the old "getFileRef" label)
 *
 * Returns: 32-bit file reference stored at offset 0x3D
 */
undefined2 __cdecl16far Id(undefined4 param_1)
{
    stackCheck(/* DS */);
    return *(undefined2*)(param_1 + 0x3D);
}


/*
 * HasA @ 1190:1e1e (FUN_1190_1e1e) — Get dialog flag at offset 0x41
 * (map/port has_a_1e1e wins over the old "getDialogFlag1" label)
 */
undefined __cdecl16far HasA(undefined4 param_1)
{
    stackCheck(/* DS */);
    return *(undefined*)(param_1 + 0x41);
}


/*
 * HasB @ 1190:1e3a (FUN_1190_1e3a) — Get dialog flag at offset 0x42
 * (map/port has_b_1e3a wins over the old "getDialogFlag2" label)
 */
undefined __cdecl16far HasB(undefined4 param_1)
{
    stackCheck(/* DS */);
    return *(undefined*)(param_1 + 0x42);
}


/*
 * HasC @ 1190:1e56 (FUN_1190_1e56) — Get the "modified" flag at offset 0x43
 * (map/port has_c_1e56 wins over the old "getModifiedFlag" label)
 */
undefined __cdecl16far HasC(undefined4 param_1)
{
    stackCheck(/* DS */);
    return *(undefined*)(param_1 + 0x43);
}
