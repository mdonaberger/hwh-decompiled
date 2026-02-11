//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1000:4e0c_FUN_1000_4e0c.c
// Function: 1000:4e0c_FUN_1000_4e0c
// Address: 1000:4e0c
// Segment: 1000 - Main code segment - Core application logic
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

/* Function: FUN_1000_4e0c at 1000:4e0c */

void __cdecl16far  // Far call - cross-segment (16-bit)
FUN_1000_4e0c(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4)

{
  int iVar1;
  undefined2 uVar2;
  undefined2 uVar3;
  undefined2 in_DX;
  // Register variable - x86 register passed by caller
  
  iVar1 = FUN_1000_360b(param_1,param_2,(char *)s_Attempted_to_remove_current_dire_1150_4931 + 0x13,
  // String constant reference
                        0x180);
  if (iVar1 != -1) {
    uVar2 = FUN_1000_4daa();
    FUN_1000_1f04(iVar1,0,0,2);
    uVar3 = FUN_1000_15dc(uVar2,in_DX);
    FUN_1000_3808(iVar1,uVar2,in_DX,uVar3);
    // Register variable - x86 register passed by caller
    uVar2 = FUN_1000_15dc(param_3,param_4);
    FUN_1000_3808(iVar1,param_3,param_4,uVar2);
    FUN_1000_3808(iVar1,0x4deb,(char *)s_AnimateIdle_____a_>things__1150_114b + 5,1);
    FUN_1000_359e(iVar1);
  }
  return;
}



