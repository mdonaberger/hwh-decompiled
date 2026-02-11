//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 10c8:00ce_FUN_10c8_00ce.c
// Function: 10c8:00ce_FUN_10c8_00ce
// Address: 10c8:00ce
// Segment: 10c8 - Unknown segment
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

/* Function: FUN_10c8_00ce at 10c8:00ce */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_10c8_00ce(byte *param_1,int param_2,char param_3)

{
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  byte *local_8;
  undefined2 uVar1;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  _local_8 = param_1;
  if (param_3 == '\0') {
    while (0 < param_2) {
      *_local_8 = *(byte *)(*_local_8 + 0x1f08);
      uVar1 = (undefined2)((ulong)_local_8 >> 0x10);
      _local_8 = (byte *)CONCAT22(uVar1,local_8 + 1);
      param_2 = param_2 + -1;
    }
  }
  else {
    while (0 < param_2) {
      switch(*_local_8) {
      case 0xca:
        *_local_8 = 0x20;
        break;
      default:
        *_local_8 = *(byte *)(*_local_8 + 0x1f08);
        break;
      case 0xd2:
        *_local_8 = 0x22;
        break;
      case 0xd3:
        *_local_8 = 0x22;
        break;
      case 0xd5:
        *_local_8 = 0x27;
      }
      uVar1 = (undefined2)((ulong)_local_8 >> 0x10);
      _local_8 = (byte *)CONCAT22(uVar1,local_8 + 1);
      param_2 = param_2 + -1;
    }
  }
  return;
}



