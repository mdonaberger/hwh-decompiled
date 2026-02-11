//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1000:185a_FUN_1000_185a.c
// Function: 1000:185a_FUN_1000_185a
// Address: 1000:185a
// Segment: 1000 - Main code segment - Core application logic
//
// Description:
//   Memory realloc - Resizes memory block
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

/* Function: FUN_1000_185a at 1000:185a */

int __cdecl16far  // Far call - cross-segment (16-bit) FUN_1000_185a(void)

{
  int iVar1;
  undefined2 in_DX;
  // Register variable - x86 register passed by caller
  
  iVar1 = FUN_1000_1808(0x128);
  *(undefined2 *)(iVar1 + 0xc) = (char *)s_Too_many_rects_in_one_time_slice_1150_1118 + 0x20;
  // String constant reference
  *(undefined2 *)(iVar1 + 10) = 0x60;
  *(undefined2 *)(iVar1 + 0x10) = (char *)s_Too_many_rects_in_one_time_slice_1150_1118 + 0x20;
  // String constant reference
  *(undefined2 *)(iVar1 + 0xe) = 0x1b9;
  return iVar1;
}



