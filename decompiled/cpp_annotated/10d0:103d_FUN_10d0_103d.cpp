//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 10d0:103d_FUN_10d0_103d.c
// Function: 10d0:103d_FUN_10d0_103d
// Address: 10d0:103d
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

/* Function: FUN_10d0_103d at 10d0:103d */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_10d0_103d(char *param_1,int *param_2,int param_3)

{
  ulong uVar1;
  char cVar2;
  int *piVar3;
  char *pcVar4;
  int iVar5;
  undefined2 uVar6;
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  char local_32 [28];
  char local_16;
  char local_15;
  char *local_14;
  char *local_10;
  undefined2 uVar7;
  char *local_c;
  
  FUN_1000_41cb();
  _local_10 = &UNK_1000_105a;
  cVar2 = FUN_10d0_0a29();
  if (cVar2 != '\0') {
    iVar5 = *param_2;
    _local_c = param_1;
    uVar6 = (undefined2)((ulong)param_2 >> 0x10);
    piVar3 = (int *)param_2;
    pcVar4 = (char *)piVar3[1];
    local_14 = param_1;
    local_15 = '\0';
    for (; (int)pcVar4 < piVar3[3]; pcVar4 = pcVar4 + 1) {
      local_16 = *local_14 != -1;
      if (local_15 != local_16) {
        _local_c = (char *)CONCAT22(iVar5,pcVar4);
        _local_10 = (char *)CONCAT22(unaff_SS,local_32);
        local_14 = &UNK_1000_10ae;
        FUN_10d0_0b79();
      }
      local_14 = (char *)CONCAT22(local_14._2_2_,(char *)local_14 + 1);
      local_15 = local_16;
    }
    if (local_15 != '\0') {
      _local_c = (char *)CONCAT22(iVar5,pcVar4);
      _local_10 = (char *)CONCAT22(unaff_SS,local_32);
      local_14 = &UNK_1000_10d5;
      FUN_10d0_0b79();
    }
    while( true ) {
      _local_10 = _local_c;
      iVar5 = iVar5 + 1;
      uVar1 = (ulong)_local_c >> 0x10;
      _local_c = (char *)CONCAT22((int)uVar1,local_c + param_3);
      if (piVar3[2] <= iVar5) break;
      pcVar4 = (char *)piVar3[1];
      local_14 = _local_c;
      local_15 = '\0';
      for (; (int)pcVar4 < piVar3[3]; pcVar4 = pcVar4 + 1) {
        _local_c = (char *)(ulong)CONCAT12(*_local_10 != -1,local_c);
        local_16 = (*_local_10 != -1) != (*local_14 != -1);
        if (local_15 != local_16) {
          _local_c = (char *)CONCAT22(iVar5,pcVar4);
          _local_10 = (char *)CONCAT22(unaff_SS,local_32);
          local_14 = (char *)0x10001134;
          FUN_10d0_0b79();
        }
        uVar7 = (undefined2)((ulong)_local_10 >> 0x10);
        _local_10 = (char *)CONCAT22(uVar7,local_10 + 1);
        local_14 = (char *)CONCAT22(local_14._2_2_,(char *)local_14 + 1);
        local_15 = local_16;
      }
      if (local_15 != '\0') {
        _local_c = (char *)CONCAT22(iVar5,pcVar4);
        _local_10 = (char *)CONCAT22(unaff_SS,local_32);
        local_14 = (char *)0x1000115e;
        FUN_10d0_0b79();
      }
    }
    iVar5 = piVar3[1];
    local_15 = '\0';
    for (; iVar5 < piVar3[3]; iVar5 = iVar5 + 1) {
      local_16 = *_local_10 != -1;
      if (local_15 != local_16) {
        _local_10 = (char *)CONCAT22(unaff_SS,local_32);
        local_14 = (char *)0x100011c3;
        FUN_10d0_0b79();
      }
      uVar7 = (undefined2)((ulong)_local_10 >> 0x10);
      _local_10 = (char *)CONCAT22(uVar7,local_10 + 1);
      local_15 = local_16;
    }
    if (local_15 != '\0') {
      _local_10 = (char *)CONCAT22(unaff_SS,local_32);
      local_14 = (char *)0x100011ea;
      FUN_10d0_0b79();
    }
  }
  _local_10 = (char *)0x100011f6;
  FUN_10d0_0d4f();
  return;
}



