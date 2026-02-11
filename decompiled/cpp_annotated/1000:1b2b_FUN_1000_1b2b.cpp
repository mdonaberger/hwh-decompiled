//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1000:1b2b_FUN_1000_1b2b.c
// Function: 1000:1b2b_FUN_1000_1b2b
// Address: 1000:1b2b
// Segment: 1000 - Main code segment - Core application logic
//
// Description:
//   AI logic - Artificial intelligence for game characters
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

/* Function: FUN_1000_1b2b at 1000:1b2b */

int __cdecl16far  // Far call - cross-segment (16-bit) FUN_1000_1b2b(int param_1)

{
  undefined2 uVar1;
  undefined2 uVar2;
  int iVar3;
  undefined2 in_DX;
  // Register variable - x86 register passed by caller
  uint uVar4;
  int *piVar5;
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  undefined4 local_e;
  
  uVar1 = FUN_1000_011b();
  *(undefined2 *)&DAT_1150_4126 = unaff_SS;
  // Data reference: segment 1150 (Data segment - Global data and strings)
  if (*(int *)&DAT_1150_4108 == 0 && *(int *)&DAT_1150_410a == 0) {
  // Data reference: segment 1150 (Data segment - Global data and strings)
    uVar2 = FUN_1000_1827();
    *(undefined2 *)&DAT_1150_410a = in_DX;
    // Data reference: segment 1150 (Data segment - Global data and strings)
    *(undefined2 *)&DAT_1150_4108 = uVar2;
    // Data reference: segment 1150 (Data segment - Global data and strings)
  }
  local_e = (int *)CONCAT22(*(undefined2 *)&DAT_1150_410a,(int *)*(undefined2 *)&DAT_1150_4108);
  // Data reference: segment 1150 (Data segment - Global data and strings)
  while( true ) {
    piVar5 = (int *)(*(int *)&DAT_1150_4108 + *(int *)&DAT_1150_4124 * 6);
    // Data reference: segment 1150 (Data segment - Global data and strings)
    if (piVar5 <= (int *)local_e) {
      iVar3 = FUN_1000_18cd();
      *(undefined2 *)&DAT_1150_412a = piVar5;
      // Data reference: segment 1150 (Data segment - Global data and strings)
      *(int *)&DAT_1150_4128 = iVar3;
      // Data reference: segment 1150 (Data segment - Global data and strings)
      FUN_1000_1a11(param_1,iVar3,piVar5);
      return iVar3;
    }
    if (*local_e == param_1) break;
    local_e = (int *)CONCAT22(local_e._2_2_,(int *)local_e + 3);
  }
  uVar4 = ((int *)local_e)[2];
  iVar3 = ((int *)local_e)[1];
  if (((uVar4 & 0x800) == 0) && (*(int *)(iVar3 + 0x16) == -0x113)) {
    *(uint *)&DAT_1150_412a = uVar4;
    // Data reference: segment 1150 (Data segment - Global data and strings)
    *(int *)&DAT_1150_4128 = iVar3;
    // Data reference: segment 1150 (Data segment - Global data and strings)
    return iVar3;
  }
  iVar3 = FUN_1000_18cd();
  *(uint *)&DAT_1150_412a = uVar4;
  // Data reference: segment 1150 (Data segment - Global data and strings)
  *(int *)&DAT_1150_4128 = iVar3;
  // Data reference: segment 1150 (Data segment - Global data and strings)
  ((int *)local_e)[2] = uVar4;
  ((int *)local_e)[1] = iVar3;
  return iVar3;
}



