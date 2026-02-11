//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1110:0265_FUN_1110_0265.c
// Function: 1110:0265_FUN_1110_0265
// Address: 1110:0265
// Segment: 1110 - Secondary code segment - System initialization and window management
//
// Description:
//   Resource loading - Loads application resources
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

/* Function: FUN_1110_0265 at 1110:0265 */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_1110_0265(void)

{
  int iVar1;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  undefined4 uVar2;
  undefined2 uVar3;
  char *pcVar4;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  *(undefined4 *)0x8a40 = 0;
  iVar1 = Ordinal_2();
  if (iVar1 != 0) {
    return;
  }
  uVar2 = Ordinal_21();
  *(undefined2 *)0x8a46 = (int)((ulong)uVar2 >> 0x10);
  *(undefined2 *)0x8a44 = (int)uVar2;
  pcVar4 = (char *)s_System_1150_3459;
  // String constant reference
  uVar3 = 0x3ec;
  uVar2 = Ordinal_21();
  *(undefined2 *)0x8a4a = (int)((ulong)uVar2 >> 0x10);
  *(undefined2 *)0x8a48 = (int)uVar2;
  Ordinal_27((char *)s_AppEventMessage_1150_11da + 6,1,0,*(undefined2 *)0x8a44,*(undefined2 *)0x8a46
  // String constant reference
             ,*(undefined4 *)0x8a40,uVar3,pcVar4);
  return;
}



