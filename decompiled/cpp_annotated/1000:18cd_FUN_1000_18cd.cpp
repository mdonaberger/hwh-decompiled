//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1000:18cd_FUN_1000_18cd.c
// Function: 1000:18cd_FUN_1000_18cd
// Address: 1000:18cd
// Segment: 1000 - Main code segment - Core application logic
//
// Description:
//   Data verify - Verifies data structures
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

/* Function: FUN_1000_18cd at 1000:18cd */

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

undefined2 * __cdecl16far  // Far call - cross-segment (16-bit) FUN_1000_18cd(void)

{
  undefined2 *puVar1;
  undefined2 *puVar2;
  undefined2 *puVar3;
  undefined2 in_DX;
  // Register variable - x86 register passed by caller
  undefined2 uVar4;
  undefined2 uVar5;
  undefined2 uVar6;
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  
  DAT_1150_4126 = unaff_SS;
  // Data reference: segment 1150 (Data segment - Global data and strings)
  puVar2 = (undefined2 *)FUN_1000_1808(0x18);
  _DAT_1150_4128 = (undefined2 *)CONCAT22(in_DX,puVar2);
  // Data reference: segment 1150 (Data segment - Global data and strings)
  puVar2[0xb] = 0xfeed;
  puVar1 = _DAT_1150_4128;
  // Data reference: segment 1150 (Data segment - Global data and strings)
  if (*(int *)0x1a == -0x113) {
    DAT_1150_4128[1] = unaff_SS;
    // Data reference: segment 1150 (Data segment - Global data and strings)
    *puVar1 = 0x10;
    uVar4 = (undefined2)((ulong)_DAT_1150_4128 >> 0x10);
    // Data reference: segment 1150 (Data segment - Global data and strings)
    puVar2 = (undefined2 *)_DAT_1150_4128;
    // Data reference: segment 1150 (Data segment - Global data and strings)
    puVar2[5] = unaff_SS;
    puVar2[4] = 0x16;
    uVar4 = (undefined2)((ulong)_DAT_1150_4128 >> 0x10);
    // Data reference: segment 1150 (Data segment - Global data and strings)
    puVar2 = (undefined2 *)_DAT_1150_4128;
    // Data reference: segment 1150 (Data segment - Global data and strings)
    puVar2[3] = unaff_SS;
    puVar2[2] = 0x14;
  }
  else {
    puVar2 = DAT_1150_4128 + 6;
    // Data reference: segment 1150 (Data segment - Global data and strings)
    DAT_1150_4128[1] = DAT_1150_412a;
    // Data reference: segment 1150 (Data segment - Global data and strings)
    *puVar1 = puVar2;
    uVar4 = DAT_1150_412a;
    // Data reference: segment 1150 (Data segment - Global data and strings)
    puVar2 = DAT_1150_4128;
    // Data reference: segment 1150 (Data segment - Global data and strings)
    puVar3 = DAT_1150_4128 + 8;
    // Data reference: segment 1150 (Data segment - Global data and strings)
    DAT_1150_4128[3] = DAT_1150_412a;
    // Data reference: segment 1150 (Data segment - Global data and strings)
    puVar2[2] = puVar3;
    uVar4 = DAT_1150_412a;
    // Data reference: segment 1150 (Data segment - Global data and strings)
    puVar2 = DAT_1150_4128;
    // Data reference: segment 1150 (Data segment - Global data and strings)
    puVar3 = DAT_1150_4128 + 9;
    // Data reference: segment 1150 (Data segment - Global data and strings)
    DAT_1150_4128[5] = DAT_1150_412a;
    // Data reference: segment 1150 (Data segment - Global data and strings)
    puVar2[4] = puVar3;
    uVar5 = (undefined2)((ulong)_DAT_1150_4128 >> 0x10);
    // Data reference: segment 1150 (Data segment - Global data and strings)
    puVar2 = (undefined2 *)_DAT_1150_4128;
    // Data reference: segment 1150 (Data segment - Global data and strings)
    puVar2[7] = 0;
    puVar2[6] = 0;
    ((undefined2 *)_DAT_1150_4128)[8] = 0xffff;
    // Data reference: segment 1150 (Data segment - Global data and strings)
    uVar5 = FUN_1000_185a();
    uVar6 = (undefined2)((ulong)_DAT_1150_4128 >> 0x10);
    // Data reference: segment 1150 (Data segment - Global data and strings)
    puVar2 = (undefined2 *)_DAT_1150_4128;
    // Data reference: segment 1150 (Data segment - Global data and strings)
    puVar2[10] = uVar4;
    puVar2[9] = uVar5;
  }
  puVar2 = DAT_1150_4128;
  // Data reference: segment 1150 (Data segment - Global data and strings)
  return puVar2;
}



