//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1098:39f4_FUN_1098_39f4.c
// Function: 1098:39f4_FUN_1098_39f4
// Address: 1098:39f4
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

/* Function: FUN_1098_39f4 at 1098:39f4 */

void __cdecl16far  // Far call - cross-segment (16-bit)
FUN_1098_39f4(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4,
             undefined2 param_5,undefined2 param_6,undefined2 param_7,undefined2 param_8,
             undefined2 param_9,undefined2 param_10,undefined2 param_11)

{
  undefined2 uVar1;
  undefined2 in_DX;
  // Register variable - x86 register passed by caller
  int unaff_BP;
  // Register variable - x86 register passed by caller
  long lVar2;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  uVar1 = FUN_1098_3982();
  lVar2 = CONCAT22(in_DX,uVar1);
  if (lVar2 != 0) {
    FUN_1098_3788(param_1,param_2,param_3,param_4,param_5,param_6,param_7,uVar1,in_DX,param_10,
    // Register variable - x86 register passed by caller
                  param_11);
    FUN_1120_0833((int)lVar2,(int)((ulong)lVar2 >> 0x10));
  }
  return;
}



