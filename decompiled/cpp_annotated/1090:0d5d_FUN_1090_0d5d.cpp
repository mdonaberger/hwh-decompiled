//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1090:0d5d_FUN_1090_0d5d.c
// Function: 1090:0d5d_FUN_1090_0d5d
// Address: 1090:0d5d
// Segment: 1090 - Code segment - Additional application functions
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

/* Function: FUN_1090_0d5d at 1090:0d5d */

undefined2 __cdecl16far  // Far call - cross-segment (16-bit)
FUN_1090_0d5d(undefined2 param_1,undefined2 param_2,undefined4 param_3,undefined2 param_4,
             undefined2 param_5,undefined2 param_6,undefined2 param_7,long param_8,int param_9,
             int *param_10)

{
  int *piVar1;
  long lVar2;
  int unaff_SI;
  // Register variable - x86 register passed by caller
  undefined2 uVar3;
  int unaff_SS;
  // Register variable - x86 register passed by caller
  long lVar4;
  long lVar5;
  int local_c;
  int *local_a;
  
  FUN_1000_41cb();
  local_a = &local_c;
  local_c = 1;
  FUN_1090_0860(param_1,param_2,param_3,param_4,param_5,param_6,param_7,param_8);
  piVar1 = (int *)param_10;
  uVar3 = (undefined2)((ulong)param_10 >> 0x10);
  if (local_c <= param_9) {
    if (param_10 != (int *)0x0) {
      *param_10 = local_c;
      piVar1[1] = (int)local_a;
      piVar1[2] = unaff_SS;
      piVar1[3] = unaff_SI;
    }
    return (undefined2)param_8;
  }
  if (param_8 != 1) {
    lVar5 = 0;
    while( true ) {
      lVar2 = (param_8 + lVar5) / 2;
      local_a = &local_c;
      local_c = 0;
      param_8 = CONCAT22(param_7,param_6);
      lVar4 = CONCAT22(param_5,param_4);
      FUN_1090_0860(param_1,param_2,param_3);
      lVar5 = lVar4;
      if (param_9 < local_c) {
        param_8 = lVar4;
        lVar5 = lVar2;
      }
      if ((lVar5 + 1 == param_8) || (lVar4 == 0)) break;
      if (param_10 != (int *)0x0) {
        *param_10 = local_c;
        piVar1[1] = (int)local_a;
        piVar1[2] = unaff_SS;
        piVar1[3] = unaff_SI;
      }
    }
    return (int)lVar5;
  }
  return 0;
}



