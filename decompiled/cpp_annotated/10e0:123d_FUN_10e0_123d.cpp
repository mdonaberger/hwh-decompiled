//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 10e0:123d_FUN_10e0_123d.c
// Function: 10e0:123d_FUN_10e0_123d
// Address: 10e0:123d
// Segment: 10e0 - Code segment - Additional application functions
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

/* Function: FUN_10e0_123d at 10e0:123d */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_10e0_123d(uint param_1,int param_2,uint param_3,int param_4,long param_5)

{
  int iVar1;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  uint uVar2;
  undefined2 local_8;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  for (uVar2 = 0; (int)uVar2 < param_5; uVar2 = uVar2 + 1) {
    iVar1 = (int)uVar2 >> 0xf;
    _local_8 = (long)*(int *)(uVar2 * 2 + param_1) + (long)*(int *)(uVar2 * 2 + param_3);
    if (_local_8 < 0x8000) {
      if (_local_8 < -0x8000) {
        _local_8 = -0x8000;
      }
    }
    else {
      _local_8 = 0x7fff;
    }
    *(undefined2 *)(uVar2 * 2 + param_1) = local_8;
  }
  return;
}



