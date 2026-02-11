//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1088:13ff_FUN_1088_13ff.c
// Function: 1088:13ff_FUN_1088_13ff
// Address: 1088:13ff
// Segment: 1088 - Unknown segment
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

/* Function: FUN_1088_13ff at 1088:13ff */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_1088_13ff(void)

{
  int iVar1;
  int in_DX;
  // Register variable - x86 register passed by caller
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  undefined2 local_26;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  FUN_1138_0000();
  *(undefined4 *)0x634c = 0;
  iVar1 = FUN_1000_415e(0x18);
  if (iVar1 != 0 || in_DX != 0) {
    *(undefined2 *)(iVar1 + 3) = 0x1088;
    *(undefined2 *)(iVar1 + 1) = (char *)s_OpenActivityResFile__OpenResFile_1150_1954 + 0x2c;
    // String constant reference
  }
  *(int *)0x6356 = in_DX;
  *(int *)0x6354 = iVar1;
  FUN_1088_12f7(*(undefined2 *)0x6354,*(undefined2 *)0x6356,0,0,0);
  *(undefined4 *)0x6350 = *(undefined4 *)0x6354;
  *(undefined2 *)0x14 = local_26;
  return;
}



