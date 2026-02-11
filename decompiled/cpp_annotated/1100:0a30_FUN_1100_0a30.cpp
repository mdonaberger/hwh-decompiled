//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1100:0a30_FUN_1100_0a30.c
// Function: 1100:0a30_FUN_1100_0a30
// Address: 1100:0a30
// Segment: 1100 - Unknown segment
//
// Description:
//   Segment function - Function in additional code segment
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

/* Function: FUN_1100_0a30 at 1100:0a30 */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_1100_0a30(undefined1 *param_1,int *param_2,int param_3)

{
  int unaff_BP;
  // Register variable - x86 register passed by caller
  byte *pbVar1;
  undefined2 uVar2;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  pbVar1 = (byte *)CONCAT22(((int *)param_2)[1],(byte *)(*param_2 + 2));
  if ((param_3 < 1) || (**(int **)param_2 < param_3)) {
    *param_1 = 0;
  }
  else {
    while( true ) {
      uVar2 = (undefined2)((ulong)pbVar1 >> 0x10);
      if (param_3 < 2) break;
      pbVar1 = (byte *)CONCAT22(uVar2,(byte *)pbVar1 + *pbVar1 + 1);
      param_3 = param_3 + -1;
    }
    FUN_10c0_0d2e((undefined1 *)param_1,param_1._2_2_,(byte *)pbVar1,uVar2);
    FUN_10c8_0206();
  }
  return;
}



