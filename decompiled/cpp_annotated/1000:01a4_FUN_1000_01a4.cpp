//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1000:01a4_FUN_1000_01a4.c
// Function: 1000:01a4_FUN_1000_01a4
// Address: 1000:01a4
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

/* Function: FUN_1000_01a4 at 1000:01a4 */

void FUN_1000_01a4(void)

{
  char *pcVar1;
  char *pcVar2;
  char *pcVar3;
  int in_stack_0000000a;
  int in_stack_0000000c;
  int in_stack_0000000e;
  int in_stack_00000010;
  uint in_stack_00000012;
  int in_stack_00000014;
  
  pcVar1 = (char *)0x43fe;
  pcVar3 = (char *)s_GetSaveFileName_1150_3bc5 + 8;
  // String constant reference
  if (in_stack_00000014 == 0) {
    pcVar1 = (char *)0x407e;
    pcVar3 = (char *)0x3f6a;
  }
  pcVar2 = (char *)(in_stack_00000012 & 0x7fff);
  if (((pcVar2 != (char *)0x7fff) && (pcVar2 != pcVar1)) &&
     ((pcVar1 < pcVar2 ||
      (((((pcVar2 != (char *)0x0 || in_stack_00000010 != 0) || in_stack_0000000e != 0) ||
        in_stack_0000000c != 0) || in_stack_0000000a != 0 && (pcVar2 < pcVar3)))))) {
    DAT_1150_0030 = 0x22;
    // Data reference: segment 1150 (Data segment - Global data and strings)
  }
  return;
}



