//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1000:1c22_FUN_1000_1c22.c
// Function: 1000:1c22_FUN_1000_1c22
// Address: 1000:1c22
// Segment: 1000 - Main code segment - Core application logic
//
// Description:
//   Save game - Saves game state to file
//
// Architecture Notes:
//   - 16-bit Windows 3.10 NE format (New Executable)
//   - Protected mode with segment:offset addressing
//   - Windows 3.1 API (WINPROCS near/far calling conventions)
//   - DAT_<seg>_<off> = Global data variables
//   - s_<name>_<seg>_<off> = String constants
//
// Refinement:
//   - Added Windows API documentation
//   - Added inline comments for data references
//   - Preserved original logic and structure
//   - Annotated calling conventions
//
// ========================================================================
//

/* Function: FUN_1000_1c22 at 1000:1c22 */

undefined4 * __cdecl16far  // Far call - cross-segment (16-bit) FUN_1000_1c22(void)

{
  undefined2 *puVar1;
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  
  DAT_1150_410c = (undefined2 *)CONCAT22(unaff_SS,(undefined2 *)0x10);
  // Data reference: segment 1150 (Data segment - Global data and strings)
  puVar1 = DAT_1150_410c;
  // Data reference: segment 1150 (Data segment - Global data and strings)
  DAT_1150_4114 = (undefined2 *)CONCAT22(unaff_SS,(undefined2 *)0x16);
  // Data reference: segment 1150 (Data segment - Global data and strings)
  DAT_1150_4110 = (undefined2 *)CONCAT22(unaff_SS,(undefined2 *)0x14);
  // Data reference: segment 1150 (Data segment - Global data and strings)
  *(undefined2 *)0x12 = 0;
  *puVar1 = 0;
  puVar1 = DAT_1150_4114;
  // Data reference: segment 1150 (Data segment - Global data and strings)
  ((undefined2 *)DAT_1150_4114)[1] = (char *)s_AnimateIdle_____a_>things__1150_114b + 5;
  // Data reference: segment 1150 (Data segment - Global data and strings)
  *puVar1 = 0x3fce;
  *DAT_1150_4110 = 0xffff;
  // Data reference: segment 1150 (Data segment - Global data and strings)
  *(undefined2 *)0x1a = 0xfeed;
  return (undefined4 *)&DAT_1150_410c;
  // Data reference: segment 1150 (Data segment - Global data and strings)
}



