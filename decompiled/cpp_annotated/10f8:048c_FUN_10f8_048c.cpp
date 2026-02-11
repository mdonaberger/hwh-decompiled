//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 10f8:048c_FUN_10f8_048c.c
// Function: 10f8:048c_FUN_10f8_048c
// Address: 10f8:048c
// Segment: 10f8 - Unknown segment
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

/* Function: FUN_10f8_048c at 10f8:048c */

void __cdecl16far  // Far call - cross-segment (16-bit)
FUN_10f8_048c(undefined2 param_1,undefined2 param_2,undefined4 param_3,int param_4)

{
  undefined1 uVar1;
  char *pcVar2;
  int iVar3;
  int iVar4;
  undefined2 uVar5;
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  
  FUN_1000_41cb();
  if (param_4 < 10) {
    pcVar2 = (char *)s_Too_many_backgrounds__Increase_k_1150_31c4 + 0x32 + param_4 * 3;
    // String constant reference
  }
  else {
    pcVar2 = (char *)s_ActivateSprite__non_text_sprite_1150_2f18 + 0x1a + param_4 * 3;
    // String constant reference
  }
  FUN_1000_480f(pcVar2,unaff_SS,&stack0xfff8,unaff_SS);
  // Register variable - x86 register passed by caller
  iVar3 = FUN_10f8_03f4(param_1,param_2,&stack0xfff8);
  if ((iVar3 != -1) && (iVar3 != param_4)) {
    uVar5 = (undefined2)((ulong)param_3 >> 0x10);
    iVar4 = (int)param_3;
    uVar1 = *(undefined1 *)(iVar4 + param_4);
    *(undefined1 *)(iVar4 + param_4) = *(undefined1 *)(iVar4 + iVar3);
    *(undefined1 *)(iVar4 + iVar3) = uVar1;
  }
  return;
}



