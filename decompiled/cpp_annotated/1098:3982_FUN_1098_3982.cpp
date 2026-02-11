//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1098:3982_FUN_1098_3982.c
// Function: 1098:3982_FUN_1098_3982
// Address: 1098:3982
// Segment: 1098 - Unknown segment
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

/* Function: FUN_1098_3982 at 1098:3982 */

undefined2 __cdecl16far  // Far call - cross-segment (16-bit) FUN_1098_3982(int param_1,int param_2,undefined2 param_3,undefined2 param_4)

{
  int iVar1;
  undefined2 uVar2;
  long lVar3;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  long lVar4;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  iVar1 = (param_1 * 8 + 0x1f) / 0x20 << 2;
  lVar3 = (long)param_2;
  uVar2 = FUN_10a8_054e(iVar1 * lVar3);
  lVar4 = CONCAT22((int)lVar3,uVar2);
  if (lVar4 != 0) {
    FUN_1098_38ef(param_3,param_4,uVar2,(int)lVar3,iVar1,param_2);
  }
  return (int)lVar4;
}



