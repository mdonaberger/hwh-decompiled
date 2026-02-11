//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 10d0:050f_FUN_10d0_050f.c
// Function: 10d0:050f_FUN_10d0_050f
// Address: 10d0:050f
// Segment: 10d0 - Code segment - Additional application functions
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

/* Function: FUN_10d0_050f at 10d0:050f */

void __cdecl16far  // Far call - cross-segment (16-bit)
FUN_10d0_050f(long param_1,long param_2,long param_3,undefined2 param_4,undefined2 param_5,
             undefined2 param_6,undefined2 param_7,long param_8)

{
  undefined4 uVar1;
  long lVar2;
  undefined2 uVar3;
  undefined2 in_DX;
  // Register variable - x86 register passed by caller
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  undefined1 local_34 [18];
  undefined1 local_22 [2];
  undefined2 uStack_20;
  undefined2 uStack_1e;
  undefined2 uStack_1c;
  undefined2 uStack_1a;
  undefined2 uStack_18;
  undefined2 uStack_16;
  long lStack_14;
  undefined2 local_10;
  undefined2 local_e;
  undefined1 *local_c;
  undefined2 local_8;
  undefined2 uVar4;
  
  FUN_1000_41cb();
  _local_c = (undefined1 *)CONCAT22(unaff_SS,local_22);
  local_e = 0x1000;
  local_10 = 0x531;
  FUN_10d0_0f4e();
  _local_8 = param_2;
  _local_c = (undefined1 *)CONCAT22(unaff_SS,local_34);
  local_e = 0x10d0;
  local_10 = 0x54a;
  uVar3 = FUN_10d0_0f4e();
  _local_c = (undefined1 *)CONCAT22(in_DX,uVar3);
  if ((param_2 != 0) && (_local_c != (undefined1 *)0x0)) {
    local_8 = (undefined2)param_8;
    uStack_1c = local_8;
    uVar4 = (undefined2)((ulong)param_8 >> 0x10);
    uStack_1a = uVar4;
    if ((param_3 == param_1) || (param_3 == param_2)) {
      _local_c = (undefined1 *)CONCAT22(param_7,param_6);
      uVar1 = _local_c;
      local_e = param_5;
      local_10 = param_4;
      lStack_14 = 0;
      uVar3 = param_7;
      uStack_18 = param_6;
      uStack_1e = 0x10d0;
      uStack_20 = 0x59c;
      uStack_16 = uVar3;
      _local_c = (undefined1 *)uVar1;
      uVar3 = FUN_10d0_048e();
      _local_8 = param_3;
      _local_c = (undefined1 *)CONCAT22(in_DX,uVar3);
      local_e = 0x10d0;
      local_10 = 0x5b6;
      FUN_10d0_070f();
    }
    else {
      _local_8 = param_8;
      _local_c = (undefined1 *)CONCAT22(param_7,param_6);
      lVar2 = (long)_local_c;
      local_e = param_5;
      local_10 = param_4;
      lStack_14 = param_3;
      uVar3 = param_7;
      uStack_18 = param_6;
      uStack_1e = 0x10d0;
      uStack_20 = 0x5e3;
      uStack_16 = uVar3;
      _local_c = (undefined1 *)lVar2;
      FUN_10d0_048e();
    }
  }
  if (_local_8 != 0) {
    _local_c = (undefined1 *)0x10d005f8;
    FUN_10d0_101a();
  }
  if (_local_c != (undefined1 *)0x0) {
    _local_c = (undefined1 *)0x10d0060d;
    FUN_10d0_101a();
  }
  return;
}



