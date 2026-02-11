//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1110:02fe_FUN_1110_02fe.c
// Function: 1110:02fe_FUN_1110_02fe
// Address: 1110:02fe
// Segment: 1110 - Secondary code segment - System initialization and window management
//
// Description:
//   Data structure initialization - Initializes data structures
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

/* Function: FUN_1110_02fe at 1110:02fe */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_1110_02fe(void)

{
  int iVar1;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  undefined2 uVar2;
  undefined2 uVar3;
  undefined4 uVar4;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  if (*(long *)0x8a44 != 0) {
    iVar1 = Ordinal_22();
    if (iVar1 == 0) {
      return;
    }
  }
  uVar4 = *(undefined4 *)0x8a40;
  uVar3 = *(undefined2 *)0x8a4a;
  uVar2 = *(undefined2 *)0x8a48;
  iVar1 = Ordinal_22();
  if (iVar1 == 0) {
    return;
  }
  Ordinal_3((char *)s_AppEventMessage_1150_11da + 6,*(undefined4 *)0x8a40,uVar2,uVar3,uVar4);
  // String constant reference
  *(undefined4 *)0x8a40 = 0;
  return;
}



