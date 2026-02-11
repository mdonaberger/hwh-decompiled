//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 10e0:08ae_FUN_10e0_08ae.c
// Function: 10e0:08ae_FUN_10e0_08ae
// Address: 10e0:08ae
// Segment: 10e0 - Code segment - Additional application functions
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

/* Function: FUN_10e0_08ae at 10e0:08ae */

undefined2 __cdecl16far  // Far call - cross-segment (16-bit) FUN_10e0_08ae(void)

{
  char cVar1;
  undefined2 uVar2;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  int iVar3;
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  FUN_10e0_002a();
  uVar2 = REGISTERWINDOWMESSAGE(0x1000,(char *)s_qwave_Next_Message_1150_21a8);
  // Register window message - Registers unique window message
  // String constant reference
  *(undefined2 *)((char *)s__scrollbar_1150_200b + 0xb) = uVar2;
  // String constant reference
  for (iVar3 = 0; iVar3 < 5; iVar3 = iVar3 + 1) {
    *(undefined2 *)(iVar3 * 4 + 0x7594) = 0;
    *(undefined2 *)(iVar3 * 4 + 0x7592) = 0;
    *(undefined2 *)(iVar3 * 2 + 0x75a6) = 0;
  }
  for (iVar3 = 0; iVar3 < 6; iVar3 = iVar3 + 1) {
    *(undefined1 *)(iVar3 + 0x7724) = 0x44;
  }
  *(undefined2 *)0x203a = 0;
  FUN_10e0_05d6(0);
  cVar1 = FUN_10e0_237f(0x56ee,0x10,1);
  if (cVar1 == '\0') {
    return 0;
  }
  return *(undefined2 *)((char *)s__scrollbar_1150_200b + 0xb);
  // String constant reference
}



