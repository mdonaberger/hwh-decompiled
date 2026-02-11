//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1030:03cb_FUN_1030_03cb.c
// Function: 1030:03cb_FUN_1030_03cb
// Address: 1030:03cb
// Segment: 1030 - Code segment - Additional application functions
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

/* Function: FUN_1030_03cb at 1030:03cb */

undefined2 * __cdecl16far  // Far call - cross-segment (16-bit) FUN_1030_03cb(undefined2 *param_1,long param_2)

{
  undefined2 *puVar1;
  int in_DX;
  // Register variable - x86 register passed by caller
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  if (param_1 == (undefined2 *)0x0) {
    puVar1 = (undefined2 *)FUN_1000_415e(0x59);
    param_1 = (undefined2 *)CONCAT22(in_DX,puVar1);
    if (puVar1 == (undefined2 *)0x0 && in_DX == 0) goto LAB_1030_0547;
  }
  FUN_1030_007a((undefined2 *)param_1,param_1._2_2_);
  ((undefined2 *)param_1)[1] = 0x1030;
  *param_1 = 0x1fc9;
  if (param_2 == 0) {
    ((undefined2 *)param_1)[0xd] = 0;
    ((undefined2 *)param_1)[0xe] = 0;
    ((undefined2 *)param_1)[0xf] = 0;
    ((undefined2 *)param_1)[0x10] = 0xffff;
    ((undefined2 *)param_1)[0x11] = 0xffff;
    ((undefined2 *)param_1)[0x12] = 0xffff;
    ((undefined2 *)param_1)[0x13] = 0;
    ((undefined2 *)param_1)[0x14] = 9;
    ((undefined2 *)param_1)[0x15] = 0;
    ((undefined2 *)param_1)[0x16] = 0;
    ((undefined2 *)param_1)[0x17] = 0;
    ((undefined2 *)param_1)[0x18] = 0;
    ((undefined2 *)param_1)[0x1b] = 0xffff;
    ((undefined2 *)param_1)[0x1d] = 1;
    ((undefined2 *)param_1)[0x1a] = 0xffff;
    ((undefined2 *)param_1)[0x1c] = 1;
    ((undefined2 *)param_1)[0x19] = 0;
  }
  else {
    FUN_1000_480f((undefined2)param_2,param_2._2_2_,(undefined2 *)param_1 + 0xd,param_1._2_2_);
  }
  *(undefined4 *)((undefined2 *)param_1 + 0x1e) = 0;
  *(undefined4 *)((undefined2 *)param_1 + 0x20) = 0;
  *(undefined4 *)((undefined2 *)param_1 + 6) = 0;
  *(undefined4 *)((undefined2 *)param_1 + 4) = 0;
  *(undefined4 *)((undefined2 *)param_1 + 9) = 0;
  *(undefined4 *)((undefined2 *)param_1 + 0xb) = 0;
  ((undefined2 *)param_1)[8] = 0;
  *(undefined4 *)((undefined2 *)param_1 + 0x22) = 0;
  *(undefined4 *)((undefined2 *)param_1 + 0x24) = 0;
  *(undefined4 *)((undefined2 *)param_1 + 0x26) = 0;
  *(undefined1 *)((undefined2 *)param_1 + 0x2c) = 0;
LAB_1030_0547:
  *(long *)0x10 = *(long *)0x10 + 1;
  return (undefined2 *)param_1;
}



