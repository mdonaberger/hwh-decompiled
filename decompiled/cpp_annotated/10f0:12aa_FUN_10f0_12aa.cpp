//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 10f0:12aa_FUN_10f0_12aa.c
// Function: 10f0:12aa_FUN_10f0_12aa
// Address: 10f0:12aa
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

/* Function: FUN_10f0_12aa at 10f0:12aa */

void __cdecl16far  // Far call - cross-segment (16-bit)
FUN_10f0_12aa(char ***param_1,undefined2 param_2,char *param_3,char ***param_4,int param_5,
             undefined4 param_6,char ***param_7)

{
  char *pcVar1;
  char *pcVar2;
  char *pcVar3;
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  undefined1 local_3e [31];
  char local_1f;
  undefined2 *local_1e;
  undefined2 local_1a;
  char ***pppcStack_18;
  undefined2 uStack_16;
  char *pcStack_14;
  char *local_12;
  char ***pppcStack_10;
  char **local_c;
  
  pcVar3 = (char *)0x1000;
  FUN_1000_41cb();
  if (param_5 != 3) {
    pcVar2 = (char *)((ulong)param_3 >> 0x10);
    pcVar1 = (char *)param_3;
    local_1f = pcVar1[2] != '\x01';
    _local_1e = (undefined2 *)CONCAT22(unaff_SS,&local_1a);
    if (*(int *)(pcVar1 + 0x1a) == 0) {
      if (param_7 == (char ***)0x0) {
        _local_1e = (undefined2 *)0x0;
      }
      else {
        _local_c = param_7;
        pcVar3 = (char *)0x1000;
        pppcStack_10 = (char ***)((char *)s_MissingApi__1150_1330 + 10);
        // String constant reference
        FUN_1000_480f();
      }
    }
    else if (param_7 == (char ***)0x0) {
      _local_c = param_4;
      pcVar3 = (char *)0x1000;
      pppcStack_10 = (char ***)0x131e;
      FUN_1000_480f();
    }
    else {
      _local_c = param_4;
      pppcStack_10 = (char ***)param_7;
      local_12 = (char *)0x1000;
      pcVar3 = (char *)s_Too_many_rects_in_one_time_slice_1150_1118;
      // String constant reference
      pcStack_14 = (char *)s_ScanRgnRects_1150_1304 + 2;
      // String constant reference
      FUN_1118_0de0();
    }
    if ((_local_1e != (undefined2 *)0x0) && (local_1f != '\0')) {
      _local_c = (char ***)CONCAT22(unaff_SS,&local_12);
      pppcStack_10 = (char ***)((char *)s_Call_to_null_engine_api__1150_1355 + 0xc);
      // String constant reference
      FUN_1090_0000();
      _local_c = (char ***)CONCAT22(unaff_SS,local_3e);
      pcVar3 = (char *)0x1098;
      pppcStack_10 = (char ***)0x1374;
      FUN_1098_170a();
    }
    if (pcVar1[2] == '\x01') {
      _local_c = param_4;
      pcVar3 = (char *)0x1000;
      pppcStack_10 = (char ***)((char *)s_Alternate_Directory_1150_138c + 8);
      // String constant reference
      FUN_1000_480f();
      _local_c = (char ***)param_6;
      pppcStack_10 = &local_c;
      uStack_16 = param_2;
      pppcStack_18 = param_1;
      local_1a = 0x1000;
      _local_1e = (undefined2 *)
                  CONCAT22((char *)s_GetPopupId_returned_invalid_id_1150_13a0 + 0x13,local_1e);
                  // String constant reference
      pcStack_14 = pcVar1;
      local_12 = pcVar2;
      FUN_10f0_11df();
    }
    else if (pcVar1[2] == '\x02') {
      _local_c = (char ***)CONCAT22(*param_4,((char ***)param_4)[1]);
      pcStack_14 = (char *)s_GButtonOpForState_saving_bits_an_1150_13d6 + 10;
      // String constant reference
      local_12 = pcVar3;
      pppcStack_10 = (char ***)pcVar1;
      FUN_10f0_438f();
      _local_c = (char ***)CONCAT22(*(undefined2 *)(pcVar1 + 0x42),*(undefined2 *)(pcVar1 + 0x40));
      pppcStack_10 = (char ***)((char *)s_GButtonOpForState_saving_bits_an_1150_13d6 + 0x22);
      // String constant reference
      FUN_1060_486b();
      _local_c = (char ***)CONCAT22(unaff_SS,&local_1a);
      pppcStack_10 = (char ***)param_4;
      local_12 = *(char **)(pcVar1 + 0x42);
      pcStack_14 = *(char **)(pcVar1 + 0x40);
      uStack_16 = 0x1060;
      pcVar3 = (char *)0x1060;
      pppcStack_18 = (char ***)((char *)s_Memory_error__1150_1416 + 6);
      // String constant reference
      FUN_1060_49b5();
    }
    else if (pcVar1[2] == '\x03') {
      _local_c = (char ***)CONCAT22(*param_4,((char ***)param_4)[1]);
      pcStack_14 = (char *)s_END_NEW_1150_1444 + 4;
      // String constant reference
      local_12 = pcVar3;
      pppcStack_10 = (char ***)pcVar1;
      FUN_10f0_42f3();
      _local_c = (char ***)param_3;
      pppcStack_10 = param_1;
      pcStack_14 = (char *)s_END_DISPOSE_1150_145c + 4;
      // String constant reference
      local_12 = pcVar3;
      FUN_10f0_1270();
    }
    if ((_local_1e != (undefined2 *)0x0) && (local_1f != '\0')) {
      _local_c = (char ***)CONCAT22(pcVar3,(char *)s_BEGIN_HIDE_1150_1475 + 5);
      // String constant reference
      FUN_1098_1744();
      _local_c = (char ***)0x10981487;
      FUN_1090_003a();
    }
  }
  return;
}



