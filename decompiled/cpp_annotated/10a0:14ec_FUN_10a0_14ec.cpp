//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 10a0:14ec_FUN_10a0_14ec.c
// Function: 10a0:14ec_FUN_10a0_14ec
// Address: 10a0:14ec
// Segment: 10a0 - Code segment - Additional application functions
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

/* Function: FUN_10a0_14ec at 10a0:14ec */

int __cdecl16far  // Far call - cross-segment (16-bit) FUN_10a0_14ec(void)

{
  undefined2 *puVar1;
  int iVar2;
  int in_DX;
  // Register variable - x86 register passed by caller
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 uVar3;
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  undefined2 local_26;
  int iVar4;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  FUN_1138_0000();
  uVar3 = 0x1000;
  iVar2 = FUN_1000_415e(0x13);
  iVar4 = in_DX;
  if (iVar2 != 0 || in_DX != 0) {
    uVar3 = 0x1048;
    FUN_1048_0000(in_DX);
    // Register variable - x86 register passed by caller
    iVar2 = in_DX;
  }
  *(int *)0x6c66 = iVar4;
  *(int *)0x6c64 = iVar2;
  puVar1 = (undefined2 *)((int)*(undefined4 *)*(undefined4 *)0x6c64 + 4);
  (*(code *)*puVar1)(uVar3,*(undefined2 *)0x6c64,*(undefined2 *)0x6c66,
                     (char *)s_Memory_error__1150_1416 + 6,0x10c8);
                     // String constant reference
  iVar2 = FUN_1080_0a15(0x15ac);
  *(undefined2 *)0x6c62 = unaff_SS;
  *(undefined2 *)0x6c60 = 0x15ac;
  if (iVar2 != -1) {
    iVar2 = FUN_1080_0a79((char *)s_engine_rf_1150_1572);
    // String constant reference
    *(undefined2 *)0x6c62 = unaff_SS;
    *(undefined2 *)0x6c60 = (char *)s_engine_rf_1150_157c;
    // String constant reference
  }
  *(undefined2 *)0x14 = local_26;
  return iVar2;
}



