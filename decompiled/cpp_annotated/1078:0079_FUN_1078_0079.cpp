//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1078:0079_FUN_1078_0079.c
// Function: 1078:0079_FUN_1078_0079
// Address: 1078:0079
// Segment: 1078 - Unknown segment
//
// Description:
//   Segment function - Function in secondary code segment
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

/* Function: FUN_1078_0079 at 1078:0079 */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_1078_0079(void)

{
  int iVar1;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 uVar2;
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  if (*(long *)0x6160 != 0) {
    FUN_1120_0833(*(undefined2 *)0x6160,*(undefined2 *)0x6162);
    *(undefined4 *)0x6160 = 0;
  }
  if (*(long *)0x615c != 0) {
    if (*(long *)((int)*(undefined4 *)0x615c + 4) != 0) {
      uVar2 = (undefined2)((ulong)*(undefined4 *)0x615c >> 0x10);
      iVar1 = (int)*(undefined4 *)0x615c;
      FUN_10f8_1888(*(undefined2 *)(iVar1 + 4),*(undefined2 *)(iVar1 + 6));
    }
    FUN_1120_0833(*(undefined2 *)0x615c,*(undefined2 *)0x615e);
    *(undefined4 *)0x615c = 0;
  }
  return;
}



