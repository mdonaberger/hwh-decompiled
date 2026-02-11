//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1120:16ba_FUN_1120_16ba.c
// Function: 1120:16ba_FUN_1120_16ba
// Address: 1120:16ba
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

/* Function: FUN_1120_16ba at 1120:16ba */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_1120_16ba(undefined4 *param_1,undefined4 *param_2,int param_3)

{
  char *pcVar1;
  char *pcVar2;
  int iVar3;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined4 local_c;
  char *local_8;
  int iVar4;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  _local_8 = (char *)*param_1;
  local_c = (char *)*param_2;
  while (0 < param_3) {
    iVar3 = (int)*_local_8;
    pcVar2 = local_8;
    pcVar1 = local_8 + 1;
    iVar4 = (int)((ulong)_local_8 >> 0x10);
    iVar4 = iVar4 + (uint)((char *)0xfffe < local_8) * 0x100;
    _local_8 = (char *)CONCAT22(iVar4,pcVar1);
    if (iVar3 < 0) {
      param_3 = param_3 - (1 - iVar3);
      while (iVar3 < 1) {
        *local_c = *_local_8;
        local_c = (char *)CONCAT22(local_c._2_2_ + (uint)((char *)0xfffe < (char *)local_c) * 0x100,
                                   (char *)local_c + 1);
        iVar3 = iVar3 + 1;
      }
      _local_8 = (char *)CONCAT22(iVar4 + (uint)((char *)0xfffe < pcVar1) * 0x100,pcVar2 + 2);
    }
    else {
      param_3 = param_3 - (iVar3 + 1);
      while (-1 < iVar3) {
        *local_c = *_local_8;
        iVar4 = (int)((ulong)_local_8 >> 0x10);
        _local_8 = (char *)CONCAT22(iVar4 + (uint)((char *)0xfffe < local_8) * 0x100,local_8 + 1);
        local_c = (char *)CONCAT22(local_c._2_2_ + (uint)((char *)0xfffe < (char *)local_c) * 0x100,
                                   (char *)local_c + 1);
        iVar3 = iVar3 + -1;
      }
    }
  }
  *param_1 = _local_8;
  *param_2 = local_c;
  return;
}



