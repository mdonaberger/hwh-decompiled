//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1128:0c33_FUN_1128_0c33.c
// Function: 1128:0c33_FUN_1128_0c33
// Address: 1128:0c33
// Segment: 1128 - Code segment - Additional system functions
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

/* Function: FUN_1128_0c33 at 1128:0c33 */

undefined2 __cdecl16far  // Far call - cross-segment (16-bit)
FUN_1128_0c33(undefined2 param_1,undefined2 param_2,long param_3,long param_4,undefined1 param_5,
             undefined2 *param_6,undefined2 param_7,undefined2 param_8,byte param_9,int param_10)

{
  undefined2 uVar1;
  undefined2 in_DX;
  // Register variable - x86 register passed by caller
  uint unaff_SS;
  // Register variable - x86 register passed by caller
  undefined2 local_14;
  undefined2 *puStack_12;
  undefined2 *local_8;
  uint uVar2;
  
  FUN_1000_41cb();
  uVar1 = FUN_10a8_054e();
  _local_8 = CONCAT22(in_DX,uVar1);
  if (_local_8 != 0) {
    if (param_3 == 0) {
      local_8 = &local_14;
      FUN_1128_0a19();
      uVar2 = unaff_SS;
    }
    else {
      uVar2 = (uint)param_9;
      local_8 = param_6;
      puStack_12 = &local_14;
      local_14 = 0x10a8;
      FUN_1128_0a58();
    }
    *(undefined4 *)((int)local_8 + 7) = 0;
    *(undefined1 *)(local_8 + 2) = param_5;
    FUN_1128_0fbb();
    _local_8 = (long)param_10;
    FUN_1128_0987();
    if (param_4 != 0) {
      _local_8 = param_4;
      FUN_1128_0ffa();
    }
  }
  return local_8;
}



