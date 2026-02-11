//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1120:0c7a_FUN_1120_0c7a.c
// Function: 1120:0c7a_FUN_1120_0c7a
// Address: 1120:0c7a
// Segment: 1120 - Code segment - Additional system functions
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

/* Function: FUN_1120_0c7a at 1120:0c7a */

long * __cdecl16far  // Far call - cross-segment (16-bit) FUN_1120_0c7a(undefined4 param_1,undefined1 param_2)

{
  uint uVar1;
  long *plVar2;
  undefined2 uVar3;
  undefined2 in_DX;
  // Register variable - x86 register passed by caller
  int unaff_BP;
  // Register variable - x86 register passed by caller
  long *local_8;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  plVar2 = (long *)FUN_1120_02ed();
  _local_8 = (long *)CONCAT22(in_DX,plVar2);
  if (_local_8 != (long *)0x0) {
    uVar1 = CONCAT11((char)((uint)plVar2 >> 8),param_2);
    _local_8 = (long *)(ulong)uVar1;
    uVar3 = FUN_1120_0486(param_1);
    if (CONCAT22(in_DX,uVar3) == 0) {
      return (long *)0x0;
    }
    *_local_8 = CONCAT22(in_DX,uVar3);
    *(undefined4 *)(uVar1 + 4) = param_1;
  }
  return local_8;
}



