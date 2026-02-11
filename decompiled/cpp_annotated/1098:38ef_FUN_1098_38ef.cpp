//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1098:38ef_FUN_1098_38ef.c
// Function: 1098:38ef_FUN_1098_38ef
// Address: 1098:38ef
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

/* Function: FUN_1098_38ef at 1098:38ef */

void __cdecl16far  // Far call - cross-segment (16-bit)
FUN_1098_38ef(uint param_1,int param_2,uint param_3,int param_4,uint param_5,int param_6)

{
  long lVar1;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  bool bVar2;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  lVar1 = (long)(int)param_5 * (long)(param_6 + -1) + (ulong)param_3;
  param_3 = (uint)lVar1;
  param_4 = param_4 + (int)((ulong)lVar1 >> 0x10) * 0x100;
  for (; 0 < param_6; param_6 = param_6 + -1) {
    FUN_1120_103c(param_1,param_2,param_3,param_4,(long)(int)param_5);
    bVar2 = CARRY2(param_1,param_5);
    param_1 = param_1 + param_5;
    param_2 = param_2 + (((int)param_5 >> 0xf) + (uint)bVar2) * 0x100;
    bVar2 = param_3 < param_5;
    param_3 = param_3 - param_5;
    param_4 = param_4 + (-(uint)bVar2 - ((int)param_5 >> 0xf)) * 0x100;
  }
  return;
}



