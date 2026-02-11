//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 10f8:0371_FUN_10f8_0371.c
// Function: 10f8:0371_FUN_10f8_0371
// Address: 10f8:0371
// Segment: 10f8 - Unknown segment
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

/* Function: FUN_10f8_0371 at 10f8:0371 */

int __cdecl16far  // Far call - cross-segment (16-bit) FUN_10f8_0371(uint *param_1,byte *param_2)

{
  uint uVar1;
  uint uVar2;
  uint uVar3;
  uint uVar4;
  uint uVar5;
  uint uVar6;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 uVar7;
  undefined2 uVar8;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  uVar1 = (*param_1 >> 8) - (uint)*param_2;
  uVar2 = (int)uVar1 >> 0xf;
  uVar7 = (undefined2)((ulong)param_1 >> 0x10);
  uVar8 = (undefined2)((ulong)param_2 >> 0x10);
  uVar3 = (((uint *)param_1)[1] >> 8) - (uint)((byte *)param_2)[1];
  uVar4 = (int)uVar3 >> 0xf;
  uVar5 = (((uint *)param_1)[2] >> 8) - (uint)((byte *)param_2)[2];
  uVar6 = (int)uVar5 >> 0xf;
  return ((uVar1 ^ uVar2) - uVar2) + ((uVar3 ^ uVar4) - uVar4) + ((uVar5 ^ uVar6) - uVar6);
}



