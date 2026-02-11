//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1000:2a5a_FUN_1000_2a5a.c
// Function: 1000:2a5a_FUN_1000_2a5a
// Address: 1000:2a5a
// Segment: 1000 - Main code segment - Core application logic
//
// Description:
//   Data structure - Implements custom data structure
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

/* Function: FUN_1000_2a5a at 1000:2a5a */

int __cdecl16far  // Far call - cross-segment (16-bit) FUN_1000_2a5a(void)

{
  int iVar1;
  int iVar2;
  int iVar3;
  int *piVar4;
  undefined2 uVar5;
  int local_a;
  int local_8;
  undefined4 local_6;
  
  local_a = 0;
  local_8 = DAT_1150_45aa;
  // Data reference: segment 1150 (Data segment - Global data and strings)
  local_6 = &DAT_1150_41c2;
  // Data reference: segment 1150 (Data segment - Global data and strings)
  while (local_8 != 0) {
    uVar5 = (undefined2)((ulong)local_6 >> 0x10);
    piVar4 = (int *)local_6;
    if (*local_6 < 0) {
      iVar2 = piVar4[3] + *local_6 + 1;
      *local_6 = *local_6 - iVar2;
      iVar3 = piVar4[5];
      iVar1 = piVar4[4];
      piVar4[7] = iVar3;
      piVar4[6] = iVar1;
      iVar3 = FUN_1000_33cc((int)(char)piVar4[2],iVar1,iVar3,iVar2);
      if (iVar3 != iVar2) {
        if ((*(byte *)((int)piVar4 + 3) & 2) == 0) {
          piVar4[1] = piVar4[1] | 0x10;
        }
      }
      local_a = local_a + 1;
    }
    local_6 = (int *)CONCAT22(uVar5,piVar4 + 10);
    local_8 = local_8 + -1;
  }
  return local_a;
}



