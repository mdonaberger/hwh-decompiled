//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1000:14f8_FUN_1000_14f8.c
// Function: 1000:14f8_FUN_1000_14f8
// Address: 1000:14f8
// Segment: 1000 - Main code segment - Core application logic
//
// Description:
//   Hash function - Computes hash values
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

/* Function: FUN_1000_14f8 at 1000:14f8 */

char * __cdecl16far  // Far call - cross-segment (16-bit) FUN_1000_14f8(char *param_1,char param_2)

{
  char *pcVar1;
  char cVar2;
  char cVar3;
  char *pcVar4;
  
  pcVar4 = (char *)param_1;
  if (((ulong)param_1 & 1) == 0) goto LAB_1000_1515;
  pcVar4 = pcVar4 + 1;
  cVar3 = *param_1;
  while (cVar3 != param_2) {
    if (cVar3 == '\0') {
      return (char *)0x0;
    }
LAB_1000_1515:
    pcVar1 = pcVar4;
    pcVar4 = pcVar4 + 2;
    cVar2 = (char)*(undefined2 *)pcVar1;
    if (cVar2 == param_2) goto LAB_1000_152e;
    cVar3 = (char)((uint)*(undefined2 *)pcVar1 >> 8);
    if (cVar2 == '\0') {
      return (char *)0x0;
    }
  }
  pcVar4 = pcVar4 + 1;
LAB_1000_152e:
  return pcVar4 + -2;
}



