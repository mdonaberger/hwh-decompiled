//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1060:67dd_FUN_1060_67dd.c
// Function: 1060:67dd_FUN_1060_67dd
// Address: 1060:67dd
// Segment: 1060 - Code segment - Additional application functions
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

/* Function: FUN_1060_67dd at 1060:67dd */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_1060_67dd(undefined4 param_1,long param_2)

{
  int iVar1;
  undefined2 uVar2;
  undefined2 unaff_CS;
  // Register variable - x86 register passed by caller
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  long local_1c [3];
  long local_10;
  undefined4 local_c;
  long *local_8;
  
  _local_8 = (long *)CONCAT22(unaff_CS,0x67ef);
  FUN_1000_41cb();
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  iVar1 = (int)param_1;
  if ((*(long *)((int)*(undefined4 *)(iVar1 + 6) + 0x21) != param_2) && (*(int *)(iVar1 + 4) != -1))
  {
    local_1c[1] = 0;
    local_10 = *(long *)(iVar1 + 0x17) - *(long *)(iVar1 + 0xf);
    if (*(long *)((int)*(undefined4 *)(iVar1 + 6) + 0x21) < param_2) {
      local_1c[0] = *(long *)((int)*(undefined4 *)(iVar1 + 6) + 0x21);
      local_1c[2] = param_2;
      _local_8 = (long *)CONCAT22(unaff_SS,local_1c);
      local_c = param_1;
      local_10 = 0x10006864;
      FUN_1060_67a1();
    }
    else {
      local_1c[0] = param_2;
      local_1c[2] = *(long *)((int)*(undefined4 *)(iVar1 + 6) + 0x21);
    }
    local_c = *(undefined4 *)((int)*(undefined4 *)(iVar1 + 6) + 0x21);
    _local_8 = (long *)0x100068b2;
    FUN_1000_4831();
    _local_8 = (long *)CONCAT22(*(undefined2 *)(iVar1 + 4),0x1000);
    local_c = CONCAT22(0x68be,(undefined2)local_c);
    FUN_10f0_4557();
    if (param_2 < *(long *)((int)*(undefined4 *)(iVar1 + 6) + 0x21)) {
      _local_8 = (long *)0x10f068e2;
      FUN_1060_67a1();
    }
  }
  return;
}



