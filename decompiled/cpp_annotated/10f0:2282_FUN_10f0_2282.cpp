//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 10f0:2282_FUN_10f0_2282.c
// Function: 10f0:2282_FUN_10f0_2282
// Address: 10f0:2282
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

/* Function: FUN_10f0_2282 at 10f0:2282 */

char ** __cdecl16far  // Far call - cross-segment (16-bit) FUN_10f0_2282(undefined4 param_1,undefined4 param_2)

{
  char **ppcVar1;
  long *plVar2;
  undefined2 in_DX;
  // Register variable - x86 register passed by caller
  int iVar3;
  char *pcVar4;
  char *pcVar5;
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  undefined4 local_12;
  char *local_e;
  char **ppcStack_c;
  char **local_8;
  
  pcVar5 = (char *)0x1000;
  FUN_1000_41cb();
  pcVar4 = (char *)((ulong)param_1 >> 0x10);
  iVar3 = (int)param_1;
  if (*(char *)(iVar3 + 2) == '\x02') {
    ppcVar1 = (char **)FUN_1128_0000();
    _local_8 = (char **)CONCAT22(in_DX,ppcVar1);
    if (_local_8 != (char **)0x0) {
      _ppcStack_c = (char **)param_2;
      local_12 = (long *)CONCAT22(iVar3,(char *)s_Too_many_rects_in_one_time_slice_1150_1118 + 0x10)
      // String constant reference
      ;
      local_e = pcVar4;
      FUN_10f0_3e52();
      _local_8 = (char **)CONCAT22(unaff_SS,(char **)((int)&local_12 + 2));
      _ppcStack_c = (char **)CONCAT22(unaff_SS,(char **)((int)&local_12 + 2));
      local_e = (char *)s_Too_many_rects_in_one_time_slice_1150_1118 + 0x10;
      // String constant reference
      local_12 = (long *)CONCAT22((char *)s_qwaveMMOpen___s_1150_22df,(long *)local_12);
      // String constant reference
      FUN_1128_0432();
    }
  }
  else {
    _ppcStack_c = (char **)CONCAT22(unaff_SS,&local_e);
    local_e = (char *)0x1000;
    local_12 = (long *)CONCAT22((char *)s_qwaveMMOpen_1150_22ef + 5,(long *)local_12);
    // String constant reference
    plVar2 = (long *)FUN_10f0_2133();
    local_12 = (long *)CONCAT22(in_DX,plVar2);
    if ((local_12 != (long *)0x0) && (*local_12 != 0)) {
      pcVar5 = (char *)s_Too_many_rects_in_one_time_slice_1150_1118 + 0x10;
      // String constant reference
      plVar2 = (long *)FUN_1128_0000();
      _local_8 = (char **)CONCAT22(in_DX,plVar2);
      if ((_local_8 != (char **)0x0) && (*(long *)_local_8 != 0)) {
        _ppcStack_c = (char **)local_12;
        local_e = (char *)s_Too_many_rects_in_one_time_slice_1150_1118 + 0x10;
        // String constant reference
        local_12 = (long *)CONCAT22((char *)s_waveOutUnprepareHeader__line_____1150_2338 + 3,
        // String constant reference
                                    (long *)local_12);
        FUN_1128_0393();
        _ppcStack_c = (char **)CONCAT22(*(int *)(iVar3 + 0x14) + (int)param_2,
                                        *(int *)(iVar3 + 0x16) + param_2._2_2_);
        local_e = (char *)s_Too_many_rects_in_one_time_slice_1150_1118 + 0x10;
        // String constant reference
        pcVar5 = (char *)s_Too_many_rects_in_one_time_slice_1150_1118 + 0x10;
        // String constant reference
        local_12 = (long *)CONCAT22((char *)s_waveOutUnprepareHeader__line_____1150_2338 + 0x27,
        // String constant reference
                                    (long *)local_12);
        FUN_1128_0470();
      }
    }
    local_8 = &local_e;
    _ppcStack_c = (char **)CONCAT22(pcVar5,(char *)s_waveOutUnprepareHeader__line_____1150_2338 +
    // String constant reference
                                           0x33);
    FUN_10f0_2232();
  }
  return local_8;
}



