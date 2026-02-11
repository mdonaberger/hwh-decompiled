//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1080:08c4_FUN_1080_08c4.c
// Function: 1080:08c4_FUN_1080_08c4
// Address: 1080:08c4
// Segment: 1080 - Code segment - Additional application functions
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

/* Function: FUN_1080_08c4 at 1080:08c4 */

undefined2 __cdecl16far  // Far call - cross-segment (16-bit) FUN_1080_08c4(void)

{
  undefined2 uVar1;
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  int in_stack_0000000a;
  long in_stack_0000000c;
  undefined2 *in_stack_00000014;
  undefined1 local_44 [32];
  undefined1 local_24 [12];
  undefined2 uStack_18;
  undefined2 uStack_16;
  undefined2 uStack_14;
  undefined *puStack_12;
  undefined1 *puStack_e;
  
  FUN_1000_41cb();
  if ((-1 < in_stack_0000000a) && (in_stack_0000000a < *(int *)0x1370)) {
    puStack_e = local_24;
    puStack_12 = &UNK_1000_08f8;
    FUN_1000_156c();
    if (in_stack_0000000c != 0) {
      puStack_e = local_24;
      puStack_12 = &UNK_1000_0911;
      FUN_1080_0856();
    }
    FUN_1080_0815();
    puStack_e = local_24;
    puStack_12 = &UNK_1000_092a;
    FUN_1000_14b6();
    puStack_e = local_24;
    puStack_12 = &UNK_1000_093c;
    FUN_10c0_0ede();
    puStack_e = local_44;
    puStack_12 = (undefined *)*(undefined4 *)(in_stack_0000000a * 6 + 0x616a);
    uStack_14 = *(undefined2 *)(in_stack_0000000a * 6 + 0x6168);
    uStack_16 = 0x10c0;
    uStack_18 = 0x962;
    uVar1 = FUN_1118_00d6();
    *in_stack_00000014 = uVar1;
    return 1;
  }
  return 0;
}



