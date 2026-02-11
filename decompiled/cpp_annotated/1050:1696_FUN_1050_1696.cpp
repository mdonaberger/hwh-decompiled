//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1050:1696_FUN_1050_1696.c
// Function: 1050:1696_FUN_1050_1696
// Address: 1050:1696
// Segment: 1050 - Code segment - Additional application functions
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

/* Function: FUN_1050_1696 at 1050:1696 */

undefined2 __cdecl16far  // Far call - cross-segment (16-bit)
FUN_1050_1696(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4,
             undefined2 param_5,undefined2 param_6,undefined2 param_7,undefined2 param_8,
             undefined2 param_9,undefined2 param_10,long *param_11)

{
  undefined2 uVar1;
  undefined2 uVar2;
  int iVar3;
  undefined2 in_DX;
  // Register variable - x86 register passed by caller
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  uVar1 = FUN_1050_141b(param_1);
  if (CONCAT22(in_DX,uVar1) == 0) {
    *param_11 = 0;
    uVar1 = 0xff3f;
  }
  else {
    uVar1 = in_DX;
    uVar2 = FUN_1050_145c(param_4,param_5,param_6,param_2,param_3);
    iVar3 = GETPRIVATEPROFILESTRING
                      (0x1000,param_3,uVar1,param_9,param_7,param_8,
                       (char *)s_0123456789ABCDEFid_hd_1150_1250 + 0x16,unaff_SS,uVar2,in_DX,param_2
                       // String constant reference
                       // Register variable - x86 register passed by caller
                      );
    *param_11 = (long)iVar3;
    if (*param_11 < 1) {
      uVar1 = 0xff40;
    }
    else {
      uVar1 = 0;
    }
  }
  return uVar1;
}



