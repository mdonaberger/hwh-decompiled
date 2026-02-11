//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1098:1fdc_FUN_1098_1fdc.c
// Function: 1098:1fdc_FUN_1098_1fdc
// Address: 1098:1fdc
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

/* Function: FUN_1098_1fdc at 1098:1fdc */

void __cdecl16far  // Far call - cross-segment (16-bit)
FUN_1098_1fdc(undefined2 param_1,undefined2 param_2,undefined4 param_3,undefined2 param_4,
             undefined2 param_5)

{
  int unaff_BP;
  // Register variable - x86 register passed by caller
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  FUN_1098_2302(param_1,param_2,param_4,param_5,
                ((*(int *)((int)param_3 + 6) - *(int *)((int)param_3 + 2)) * 8 + 0x1f) / 0x20 << 2,0
                ,(int)param_3,param_3._2_2_);
  return;
}



