//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1000:1994_FUN_1000_1994.c
// Function: 1000:1994_FUN_1000_1994
// Address: 1000:1994
// Segment: 1000 - Main code segment - Core application logic
//
// Description:
//   Collision detection - Checks for object collisions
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

/* Function: FUN_1000_1994 at 1000:1994 */

int __cdecl16far  // Far call - cross-segment (16-bit) FUN_1000_1994(int param_1)

{
  undefined2 uVar1;
  int iVar2;
  int iVar3;
  
  iVar2 = DAT_1150_4124;
  // Data reference: segment 1150 (Data segment - Global data and strings)
  iVar3 = DAT_1150_410a;
  // Data reference: segment 1150 (Data segment - Global data and strings)
  uVar1 = DAT_1150_4108;
  // Data reference: segment 1150 (Data segment - Global data and strings)
  DAT_1150_4124 = DAT_1150_4124 + param_1;
  // Data reference: segment 1150 (Data segment - Global data and strings)
  DAT_1150_4108 = FUN_1000_1827();
  // Data reference: segment 1150 (Data segment - Global data and strings)
  if (DAT_1150_4108 == 0 && DAT_1150_410a == 0) {
  // Data reference: segment 1150 (Data segment - Global data and strings)
    iVar3 = 0;
  }
  else {
    FUN_1000_120a(DAT_1150_4108,DAT_1150_410a,uVar1,iVar3,iVar2 * 6);
    // Data reference: segment 1150 (Data segment - Global data and strings)
    FUN_1000_189a(uVar1,iVar3);
    iVar3 = DAT_1150_4108 + iVar2 * 6;
    // Data reference: segment 1150 (Data segment - Global data and strings)
  }
  return iVar3;
}



