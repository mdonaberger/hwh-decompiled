//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1000:4712_FUN_1000_4712.c
// Function: 1000:4712_FUN_1000_4712
// Address: 1000:4712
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

/* Function: FUN_1000_4712 at 1000:4712 */

int __cdecl16far  // Far call - cross-segment (16-bit) FUN_1000_4712(int param_1,int param_2,uint param_3,uint param_4,undefined2 param_5)

{
  int iVar1;
  int iVar2;
  uint uVar3;
  uint in_DX;
  // Register variable - x86 register passed by caller
  uint uVar4;
  
  if (param_1 == 0 && param_2 == 0) {
    iVar1 = FUN_1000_4614(param_3,param_4,param_5);
  }
  else {
    if (param_3 == 0 && param_4 == 0) {
      FUN_1000_46e0(param_1,param_2,param_5);
    }
    else if (param_1 == 0) {
      iVar1 = GLOBALHANDLE();
      if (iVar1 != 0) {
        GLOBALUNLOCK((char *)s_AppEventMessage_1150_11da + 6,iVar1,param_2);
        // String constant reference
        iVar2 = GLOBALREALLOC((char *)s_AppEventMessage_1150_11da + 6,DAT_1150_0045 | 2,param_3,
        // Data reference: segment 1150 (Data segment - Global data and strings)
                              param_4);
        if (iVar2 != 0) {
          iVar1 = GLOBALLOCK((char *)s_AppEventMessage_1150_11da + 6,iVar2,iVar1);
          // String constant reference
          return iVar1;
        }
      }
    }
    else {
      iVar1 = FUN_1000_4614(param_3,param_4,param_5);
      if (iVar1 != 0 || in_DX != 0) {
        uVar4 = in_DX;
        uVar3 = FUN_1000_445d();
        if ((uVar4 <= param_4) && ((param_4 != uVar4 || (uVar3 < param_3)))) {
          param_3 = uVar3;
        }
        FUN_1000_120a(iVar1,in_DX,param_1,param_2,param_3);
        // Register variable - x86 register passed by caller
        FUN_1000_46e0(param_1,param_2,param_5);
        return iVar1;
      }
    }
    iVar1 = 0;
  }
  return iVar1;
}



