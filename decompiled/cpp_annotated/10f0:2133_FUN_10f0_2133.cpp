//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 10f0:2133_FUN_10f0_2133.c
// Function: 10f0:2133_FUN_10f0_2133
// Address: 10f0:2133
// Segment: 10f0 - Code segment - Additional application functions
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

/* Function: FUN_10f0_2133 at 10f0:2133 */

undefined2 __cdecl16far  // Far call - cross-segment (16-bit) FUN_10f0_2133(undefined4 *param_1,undefined4 param_2)

{
  char cVar1;
  int iVar2;
  undefined2 uVar3;
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  undefined2 ****local_10;
  
  FUN_1000_41cb();
  *param_1 = param_2;
  uVar3 = (undefined2)((ulong)param_2 >> 0x10);
  iVar2 = (int)param_2;
  *(undefined1 *)((undefined4 *)param_1 + 1) = *(undefined1 *)(iVar2 + 3);
  *(undefined1 *)(iVar2 + 3) = 1;
  if ((*(long *)(iVar2 + 8) == 0) && (*(char *)(iVar2 + 2) == '\x01')) {
    FUN_10f0_2bb0();
    FUN_1000_4a6b();
    _local_10 = (undefined2 *****)0x100021a1;
    cVar1 = FUN_1038_00d0();
    if (cVar1 == '\0') {
      _local_10 = (undefined2 *****)CONCAT22(&stack0xfff4,0x1038);
      FUN_10f0_2be1();
      _local_10 = (undefined2 *****)CONCAT22(unaff_SS,&local_10);
      FUN_10f0_0f44();
      if (_local_10 != (undefined2 *****)0x0) {
        _local_10 = (undefined2 *****)CONCAT22(iVar2,(undefined2 *****)0x1038);
        FUN_10f0_0d55();
      }
      _local_10 = (undefined2 *****)
                  CONCAT22((char *)s_qwCLOSE__count____d__gWaveOpen___1150_21dd + 0x19,local_10);
                  // String constant reference
      FUN_10f0_110d();
      _local_10 = (undefined2 *****)
                  CONCAT22((char *)s_qwCLOSE__count____d__gWaveOpen___1150_21dd + 0x26,local_10);
                  // String constant reference
      FUN_1038_0105();
    }
    _local_10 = (undefined2 *****)
                CONCAT22((char *)s_qwCLOSE__count____d__gWaveOpen___1150_21dd + 0x33,local_10);
                // String constant reference
    FUN_10f0_2d55();
  }
  return *(undefined2 *)(iVar2 + 8);
}



