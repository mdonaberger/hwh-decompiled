//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1100:0c50_FUN_1100_0c50.c
// Function: 1100:0c50_FUN_1100_0c50
// Address: 1100:0c50
// Segment: 1100 - Unknown segment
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

/* Function: FUN_1100_0c50 at 1100:0c50 */

uint __cdecl16far  // Far call - cross-segment (16-bit) FUN_1100_0c50(undefined2 param_1,undefined2 param_2,int param_3,char param_4)

{
  uint uVar1;
  undefined1 extraout_AH;
  undefined1 extraout_AH_00;
  undefined1 uVar2;
  int unaff_SI;
  // Register variable - x86 register passed by caller
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  int local_12;
  
  FUN_1000_41cb();
  local_12 = FUN_10c0_09c3();
  if ((param_4 == '\0') || (CONCAT22(8,unaff_SS) != 8)) {
    local_12 = 0xca6;
    FUN_1100_0c27();
    uVar1 = param_3 + 0xcd04;
  }
  else {
    uVar1 = unaff_SI - (int)&stack0xfff0;
  }
  if (local_12 == 0) {
    uVar1 = FUN_1100_0bcc();
    if ((char)uVar1 != '\0') {
      FUN_1128_1390();
      uVar2 = extraout_AH;
      if ((param_4 != '\0') && (CONCAT22(param_2,param_1) == 8)) {
        FUN_1128_1402();
        uVar2 = extraout_AH_00;
      }
      return CONCAT11(uVar2,1);
    }
  }
  return uVar1 & 0xff00;
}



