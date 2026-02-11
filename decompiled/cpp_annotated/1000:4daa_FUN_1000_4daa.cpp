//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1000:4daa_FUN_1000_4daa.c
// Function: 1000:4daa_FUN_1000_4daa
// Address: 1000:4daa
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

/* Function: FUN_1000_4daa at 1000:4daa */

undefined2 __cdecl16far  // Far call - cross-segment (16-bit) FUN_1000_4daa(void)

{
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 local_a;
  char local_8;
  char local_7;
  undefined1 local_6;
  undefined1 local_5;
  undefined1 local_4;
  undefined1 local_3;
  int iStack_2;
  
  iStack_2 = unaff_BP + 1;
  FUN_1000_5344(&local_a);
  FUN_1000_535d(&local_6);
  FUN_1000_32f7(0x8eba,(char *)s_AnimateIdle_____a_>things__1150_114b + 5,
                (char *)s__02d__02d__04d__2d__02d__02d__02_1150_4dc8,
                // String constant reference
                (char *)s_AnimateIdle_____a_>things__1150_114b + 5,(int)local_7,(int)local_8,local_a
                ,local_5,local_6,local_3,local_4);
  return 0x8eba;
}



