//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1110:19ca_FUN_1110_19ca.c
// Function: 1110:19ca_FUN_1110_19ca
// Address: 1110:19ca
// Segment: 1110 - Secondary code segment - System initialization and window management
//
// Description:
//   Segment function - Function in additional code segment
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

/* Function: FUN_1110_19ca at 1110:19ca */

uint __cdecl16far  // Far call - cross-segment (16-bit) FUN_1110_19ca(int param_1,char param_2,char param_3)

{
  uint uVar1;
  int iVar2;
  uint uVar3;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  uVar1 = GETASYNCKEYSTATE(0x1000,param_1);
  // Get async key state - Retrieves key state for current input
  if ((param_3 != '\0') && ((param_1 == 1 || (param_1 == 2)))) {
    iVar2 = SWAPMOUSEBUTTON((char *)s_AppEventMessage_1150_11da + 6,0);
    // Swap mouse button - Swaps left/right mouse buttons
    // String constant reference
    if (iVar2 != 0) {
      SWAPMOUSEBUTTON((char *)s_AppEventMessage_1150_11da + 6,1);
      // Swap mouse button - Swaps left/right mouse buttons
      // String constant reference
      if (param_1 == 1) {
        param_1 = 2;
      }
      else if (param_1 == 2) {
        param_1 = 1;
      }
    }
  }
  if ((-1 < param_1) && (param_1 < 0x100)) {
    if ((*(byte *)(param_1 + -0x73a9) & 2) == 0) {
      uVar3 = GETKEYSTATE((char *)s_AppEventMessage_1150_11da + 6,param_1);
      // Get key state - Retrieves virtual key state
      // String constant reference
      *(byte *)(param_1 + -0x73a9) = (byte)uVar3 | 2;
    }
    else {
      if ((uVar1 & 1) != 0) {
        *(byte *)(param_1 + -0x73a9) = *(byte *)(param_1 + -0x73a9) ^ 1;
      }
      uVar3 = *(byte *)(param_1 + -0x73a9) & 1;
      if ((uVar1 & 0x8080) != 0) {
        uVar3 = uVar3 | 0x8000;
      }
    }
    if (param_2 != '\0') {
      uVar1 = uVar3;
    }
  }
  return uVar1;
}



