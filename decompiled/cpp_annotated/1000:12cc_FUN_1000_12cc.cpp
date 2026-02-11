//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1000:12cc_FUN_1000_12cc.c
// Function: 1000:12cc_FUN_1000_12cc
// Address: 1000:12cc
// Segment: 1000 - Main code segment - Core application logic
//
// Description:
//   Script parser - Parses script commands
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

/* Function: FUN_1000_12cc at 1000:12cc */

char * __cdecl16far  // Far call - cross-segment (16-bit) FUN_1000_12cc(char *param_1,int param_2,char *param_3,undefined2 param_4)

{
  char *pcVar1;
  undefined4 local_6;
  
  if (param_1 != (char *)0x0 || param_2 != 0) {
    DAT_1150_8e04 = (char *)CONCAT22(param_2,param_1);
    // Data reference: segment 1150 (Data segment - Global data and strings)
  }
  while (pcVar1 = (char *)DAT_1150_8e04, *DAT_1150_8e04 != '\0') {
  // Data reference: segment 1150 (Data segment - Global data and strings)
    local_6 = (char *)CONCAT22(param_4,param_3);
    while ((*local_6 != '\0' && (*local_6 != *DAT_1150_8e04))) {
    // Data reference: segment 1150 (Data segment - Global data and strings)
      local_6 = (char *)CONCAT22(local_6._2_2_,(char *)local_6 + 1);
    }
    if (*local_6 == '\0') break;
    DAT_1150_8e04 = (char *)CONCAT22(DAT_1150_8e04._2_2_,(char *)DAT_1150_8e04 + 1);
    // Data reference: segment 1150 (Data segment - Global data and strings)
  }
  if (*DAT_1150_8e04 == '\0') {
  // Data reference: segment 1150 (Data segment - Global data and strings)
    pcVar1 = (char *)0x0;
  }
  else {
    while (*DAT_1150_8e04 != '\0') {
    // Data reference: segment 1150 (Data segment - Global data and strings)
      local_6 = (char *)CONCAT22(param_4,param_3);
      while (*local_6 != '\0') {
        if (*local_6 == *DAT_1150_8e04) {
        // Data reference: segment 1150 (Data segment - Global data and strings)
          *DAT_1150_8e04 = '\0';
          // Data reference: segment 1150 (Data segment - Global data and strings)
          DAT_1150_8e04 = (char *)CONCAT22(DAT_1150_8e04._2_2_,(char *)DAT_1150_8e04 + 1);
          // Data reference: segment 1150 (Data segment - Global data and strings)
          return pcVar1;
        }
        local_6 = (char *)CONCAT22(local_6._2_2_,(char *)local_6 + 1);
      }
      DAT_1150_8e04 = (char *)CONCAT22(DAT_1150_8e04._2_2_,(char *)DAT_1150_8e04 + 1);
      // Data reference: segment 1150 (Data segment - Global data and strings)
    }
  }
  return pcVar1;
}



