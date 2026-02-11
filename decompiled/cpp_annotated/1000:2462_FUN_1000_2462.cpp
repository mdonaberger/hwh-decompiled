//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1000:2462_FUN_1000_2462.c
// Function: 1000:2462_FUN_1000_2462
// Address: 1000:2462
// Segment: 1000 - Main code segment - Core application logic
//
// Description:
//   Data encrypt - Encrypts data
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

/* Function: FUN_1000_2462 at 1000:2462 */

void __cdecl16near  // Near call - same segment (16-bit) FUN_1000_2462(void)

{
  byte bVar1;
  byte bVar2;
  byte in_AL;
  // Register variable - x86 register passed by caller
  byte bVar4;
  byte bVar5;
  char *unaff_DI;
  // Register variable - x86 register passed by caller
  undefined2 unaff_ES;
  // Register variable - x86 register passed by caller
  byte in_AF;
  // Register variable - x86 register passed by caller
  byte bVar3;
  
  bVar2 = 9 < (in_AL + 0x90 & 0xf) | in_AF;
  bVar4 = in_AL + 0x90 + bVar2 * '\x06';
  bVar3 = 0x90 < (bVar4 & 0xf0) | 0x6f < in_AL | bVar2 * (0xf9 < bVar4);
  bVar4 = bVar4 + bVar3 * '`';
  bVar1 = bVar4 + 0x40;
  bVar5 = bVar1 + bVar3;
  bVar2 = 9 < (bVar5 & 0xf) | bVar2;
  bVar5 = bVar5 + bVar2 * '\x06';
  *unaff_DI = bVar5 + (0x90 < (bVar5 & 0xf0) |
                      (0xbf < bVar4 || CARRY1(bVar1,bVar3)) | bVar2 * (0xf9 < bVar5)) * '`';
  return;
}



