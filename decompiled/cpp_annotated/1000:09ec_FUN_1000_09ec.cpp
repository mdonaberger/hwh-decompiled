//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1000:09ec_FUN_1000_09ec.c
// Function: 1000:09ec_FUN_1000_09ec
// Address: 1000:09ec
// Segment: 1000 - Main code segment - Core application logic
//
// Description:
//   Game state update - Updates Hollywood High game state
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

/* Function: FUN_1000_09ec at 1000:09ec */

undefined4 __cdecl16near  // Near call - same segment (16-bit) FUN_1000_09ec(void)

{
  byte bVar1;
  undefined2 in_AX;
  // Register variable - x86 register passed by caller
  byte bVar2;
  byte bVar3;
  uint in_DX;
  // Register variable - x86 register passed by caller
  undefined2 *unaff_DI;
  // Register variable - x86 register passed by caller
  undefined2 unaff_ES;
  // Register variable - x86 register passed by caller
  
  bVar3 = (byte)(in_DX / 100);
  bVar2 = (byte)(in_DX % 100);
  bVar1 = bVar3 % 10;
  bVar3 = bVar3 / 10 << 4 | bVar1;
  *unaff_DI = CONCAT11(bVar3,bVar2 % 10 | bVar2 / 10 << 4);
  return CONCAT22(CONCAT11(bVar3,bVar1),in_AX);
  // Register variable - x86 register passed by caller
}



