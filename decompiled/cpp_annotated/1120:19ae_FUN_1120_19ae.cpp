//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1120:19ae_FUN_1120_19ae.c
// Function: 1120:19ae_FUN_1120_19ae
// Address: 1120:19ae
// Segment: 1120 - Code segment - Additional system functions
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

/* Function: FUN_1120_19ae at 1120:19ae */

void __cdecl16far  // Far call - cross-segment (16-bit)
FUN_1120_19ae(undefined2 param_1,undefined2 param_2,undefined4 param_3,int param_4,uint param_5)

{
  uint uVar1;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  int iVar2;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  uVar1 = param_5;
  FUN_1098_04e1(param_3);
  for (iVar2 = 0; iVar2 < param_4; iVar2 = iVar2 + 1) {
    FUN_1120_17a7(&param_1);
    param_3 = CONCAT22((int)((ulong)param_3 >> 0x10) +
                       (((int)uVar1 >> 0xf) + (uint)CARRY2((uint)param_3,uVar1)) * 0x100,
                       (uint)param_3 + uVar1);
  }
  return;
}



