//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 10a8:0ea4_FUN_10a8_0ea4.c
// Function: 10a8:0ea4_FUN_10a8_0ea4
// Address: 10a8:0ea4
// Segment: 10a8 - Unknown segment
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

/* Function: FUN_10a8_0ea4 at 10a8:0ea4 */

uint __cdecl16far  // Far call - cross-segment (16-bit) FUN_10a8_0ea4(undefined4 param_1,undefined2 param_2,undefined1 *param_3)

{
  undefined4 *puVar1;
  byte extraout_AH;
  undefined2 in_DX;
  // Register variable - x86 register passed by caller
  int unaff_BP;
  // Register variable - x86 register passed by caller
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  puVar1 = (undefined4 *)FUN_10c0_1302((int)param_1,(int)((ulong)param_1 >> 0x10),param_2);
  if ((undefined4 *)CONCAT22(in_DX,puVar1) != (undefined4 *)0x0) {
    FUN_1120_103c(*(undefined2 *)(long)(int)(**(byte **)CONCAT22(in_DX,puVar1) + 1),
    // Register variable - x86 register passed by caller
                  *(undefined2 *)(**(byte **)CONCAT22(in_DX,puVar1) + 3),(undefined1 *)param_3,
                  // Register variable - x86 register passed by caller
                  param_3._2_2_);
    return (uint)CONCAT31((uint3)extraout_AH,1);
  }
  *param_3 = 0;
  return (uint)puVar1 & 0xff00;
}



