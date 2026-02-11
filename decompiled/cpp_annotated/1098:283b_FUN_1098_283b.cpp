//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1098:283b_FUN_1098_283b.c
// Function: 1098:283b_FUN_1098_283b
// Address: 1098:283b
// Segment: 1098 - Unknown segment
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

/* Function: FUN_1098_283b at 1098:283b */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_1098_283b(void)

{
  undefined1 local_26 [18];
  char *pcStack_14;
  undefined2 uStack_12;
  char *pcStack_10;
  
  FUN_1000_41cb();
  FUN_1098_27a9();
  pcStack_10 = local_26;
  uStack_12 = 0x1000;
  pcStack_14 = (char *)s_qwADD__fid____d__snd____d__callb_1150_28c1 + 0x55;
  // String constant reference
  FUN_1000_156c();
  pcStack_10 = (char *)s_Unable_to_load_sound__d__d_1150_2922 + 1;
  // String constant reference
  CREATEFONTINDIRECT();
  return;
}



