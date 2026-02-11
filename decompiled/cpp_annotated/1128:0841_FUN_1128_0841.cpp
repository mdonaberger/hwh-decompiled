//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1128:0841_FUN_1128_0841.c
// Function: 1128:0841_FUN_1128_0841
// Address: 1128:0841
// Segment: 1128 - Code segment - Additional system functions
//
// Description:
//   Segment function - Function in additional code segment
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

/* Function: FUN_1128_0841 at 1128:0841 */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_1128_0841(ulong param_1,char param_2,int *param_3)

{
  int iVar1;
  int iVar2;
  int iVar3;
  int *piVar4;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 uVar5;
  char cVar6;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  iVar1 = GETSYSTEMMETRICS(0x1000,5);
  // Get system metrics - Retrieves system configuration values
  iVar2 = GETSYSTEMMETRICS((char *)s_AppEventMessage_1150_11da + 6,6);
  // Get system metrics - Retrieves system configuration values
  // String constant reference
  cVar6 = '\0';
  piVar4 = (int *)param_3;
  uVar5 = (undefined2)((ulong)param_3 >> 0x10);
  if ((param_1 & 0xc00000) == 0xc00000) {
    iVar3 = GETSYSTEMMETRICS((char *)s_AppEventMessage_1150_11da + 6,4);
    // Get system metrics - Retrieves system configuration values
    // String constant reference
    *param_3 = *param_3 - (iVar3 - iVar2);
  }
  else if ((param_1 & 0x800000) != 0x800000) {
    if ((param_1 & 0x400000) == 0x400000) {
      cVar6 = '\0';
      iVar3 = GETSYSTEMMETRICS((char *)s_AppEventMessage_1150_11da + 6,8);
      // Get system metrics - Retrieves system configuration values
      // String constant reference
      *param_3 = *param_3 - iVar3;
      iVar3 = GETSYSTEMMETRICS((char *)s_AppEventMessage_1150_11da + 6,8);
      // Get system metrics - Retrieves system configuration values
      // String constant reference
      piVar4[2] = piVar4[2] + iVar3;
      iVar3 = GETSYSTEMMETRICS((char *)s_AppEventMessage_1150_11da + 6,7);
      // Get system metrics - Retrieves system configuration values
      // String constant reference
      piVar4[1] = piVar4[1] - iVar3;
      iVar3 = GETSYSTEMMETRICS((char *)s_AppEventMessage_1150_11da + 6,7);
      // Get system metrics - Retrieves system configuration values
      // String constant reference
      piVar4[3] = piVar4[3] + iVar3;
    }
    goto LAB_1128_08ef;
  }
  cVar6 = '\x01';
LAB_1128_08ef:
  if ((param_1 & 0x40000) == 0x40000) {
    iVar3 = GETSYSTEMMETRICS((char *)s_AppEventMessage_1150_11da + 6,0x21);
    // Get system metrics - Retrieves system configuration values
    // String constant reference
    *param_3 = *param_3 - (iVar3 - iVar2);
    iVar3 = GETSYSTEMMETRICS((char *)s_AppEventMessage_1150_11da + 6,0x21);
    // Get system metrics - Retrieves system configuration values
    // String constant reference
    piVar4[2] = piVar4[2] + (iVar3 - iVar2);
    iVar3 = GETSYSTEMMETRICS((char *)s_AppEventMessage_1150_11da + 6,0x20);
    // Get system metrics - Retrieves system configuration values
    // String constant reference
    piVar4[1] = piVar4[1] - (iVar3 - iVar1);
    iVar3 = GETSYSTEMMETRICS((char *)s_AppEventMessage_1150_11da + 6,0x20);
    // Get system metrics - Retrieves system configuration values
    // String constant reference
    piVar4[3] = piVar4[3] + (iVar3 - iVar1);
    cVar6 = '\x01';
  }
  if (param_2 != '\0') {
    iVar3 = GETSYSTEMMETRICS((char *)s_AppEventMessage_1150_11da + 6,0xf);
    // Get system metrics - Retrieves system configuration values
    // String constant reference
    *param_3 = *param_3 - (iVar3 + iVar2);
    cVar6 = '\x01';
  }
  if (cVar6 != '\0') {
    *param_3 = *param_3 - iVar2;
    piVar4[2] = piVar4[2] + iVar2;
    piVar4[1] = piVar4[1] - iVar1;
    piVar4[3] = piVar4[3] + iVar1;
  }
  return;
}



