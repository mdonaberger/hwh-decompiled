//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 10b0:067f_FUN_10b0_067f.c
// Function: 10b0:067f_FUN_10b0_067f
// Address: 10b0:067f
// Segment: 10b0 - Code segment - Additional application functions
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

/* Function: FUN_10b0_067f at 10b0:067f */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_10b0_067f(long param_1)

{
  int iVar1;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 uVar2;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  if (param_1 != 0) {
    uVar2 = (undefined2)((ulong)param_1 >> 0x10);
    iVar1 = (int)param_1;
    if (*(int *)(iVar1 + 0x20) != 0) {
      FUN_10b0_05bd(iVar1,uVar2);
      FREELIBRARY(0x1000,*(undefined2 *)(iVar1 + 0x20));
    }
    FUN_1120_0833(iVar1,uVar2);
  }
  return;
}



