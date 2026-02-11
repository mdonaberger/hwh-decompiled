//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1000:16a2_FUN_1000_16a2.c
// Function: 1000:16a2_FUN_1000_16a2
// Address: 1000:16a2
// Segment: 1000 - Main code segment - Core application logic
//
// Description:
//   Dynamic API loader - Loads Windows API functions from KERNEL.DLL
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

/* Function: FUN_1000_16a2 at 1000:16a2 */

void __cdecl16far  // Far call - cross-segment (16-bit) FUN_1000_16a2(void)

{
  char *pcVar1;
  undefined2 unaff_CS;
  // Register variable - x86 register passed by caller
  undefined4 uVar2;
  long lVar3;
  char *pcVar4;
  char *pcVar5;
  char *pcVar6;
  
  pcVar6 = (char *)s_AnimateIdle_____a_>things__1150_114b + 5;
  pcVar1 = (char *)GETMODULEHANDLE(unaff_CS,(char *)s_KERNEL_1150_412c);
  // Get module handle - Retrieves handle to DLL or EXE for API calls
  // String constant reference
  lVar3 = CONCAT22(DAT_1150_8e28,DAT_1150_8e26);
  // Data reference: segment 1150 (Data segment - Global data and strings)
  if (pcVar1 == (char *)0x0) {
    pcVar5 = (char *)0xffff;
    pcVar4 = (char *)s_AnimateIdle_____a_>things__1150_114b + 5;
    pcVar1 = (char *)s_Failure_to_find_GlobalAlloc____i_1150_4198;
    // String constant reference
  }
  else {
    pcVar5 = pcVar1;
    uVar2 = GETPROCADDRESS((char *)s_AppEventMessage_1150_11da + 6,(char *)s_GlobalAlloc_1150_4133,
    // Get procedure address - Resolves function pointer from DLL by name
    // String constant reference
                           (char *)s_AnimateIdle_____a_>things__1150_114b + 5);
    DAT_1150_8e18 = (int)((ulong)uVar2 >> 0x10);
    // Data reference: segment 1150 (Data segment - Global data and strings)
    DAT_1150_8e16 = (int)uVar2;
    // Data reference: segment 1150 (Data segment - Global data and strings)
    pcVar4 = pcVar1;
    uVar2 = GETPROCADDRESS((char *)s_AppEventMessage_1150_11da + 6,(char *)s_GlobalFree_1150_413f,
    // Get procedure address - Resolves function pointer from DLL by name
    // String constant reference
                           (char *)s_AnimateIdle_____a_>things__1150_114b + 5);
    DAT_1150_8e1c = (int)((ulong)uVar2 >> 0x10);
    // Data reference: segment 1150 (Data segment - Global data and strings)
    DAT_1150_8e1a = (int)uVar2;
    // Data reference: segment 1150 (Data segment - Global data and strings)
    uVar2 = GETPROCADDRESS((char *)s_AppEventMessage_1150_11da + 6,(char *)s_GlobalLock_1150_414a,
    // Get procedure address - Resolves function pointer from DLL by name
    // String constant reference
                           (char *)s_AnimateIdle_____a_>things__1150_114b + 5);
    DAT_1150_8e20 = (int)((ulong)uVar2 >> 0x10);
    // Data reference: segment 1150 (Data segment - Global data and strings)
    DAT_1150_8e1e = (int)uVar2;
    // Data reference: segment 1150 (Data segment - Global data and strings)
    uVar2 = GETPROCADDRESS((char *)s_AppEventMessage_1150_11da + 6,(char *)s_GlobalUnlock_1150_4155,
    // Get procedure address - Resolves function pointer from DLL by name
    // String constant reference
                           (char *)s_AnimateIdle_____a_>things__1150_114b + 5);
    DAT_1150_8e24 = (int)((ulong)uVar2 >> 0x10);
    // Data reference: segment 1150 (Data segment - Global data and strings)
    DAT_1150_8e22 = (int)uVar2;
    // Data reference: segment 1150 (Data segment - Global data and strings)
    lVar3 = GETPROCADDRESS((char *)s_AppEventMessage_1150_11da + 6,(char *)s_GlobalHandle_1150_4162,
    // Get procedure address - Resolves function pointer from DLL by name
    // String constant reference
                           (char *)s_AnimateIdle_____a_>things__1150_114b + 5);
    if ((((DAT_1150_8e16 != 0 || DAT_1150_8e18 != 0) && (DAT_1150_8e1a != 0 || DAT_1150_8e1c != 0))
    // Data reference: segment 1150 (Data segment - Global data and strings)
        && (DAT_1150_8e1e != 0 || DAT_1150_8e20 != 0)) &&
        // Data reference: segment 1150 (Data segment - Global data and strings)
       ((DAT_1150_8e22 != 0 || DAT_1150_8e24 != 0 && (lVar3 != 0)))) goto LAB_1000_1762;
       // Data reference: segment 1150 (Data segment - Global data and strings)
  }
  DAT_1150_8e28 = (undefined2)((ulong)lVar3 >> 0x10);
  // Data reference: segment 1150 (Data segment - Global data and strings)
  DAT_1150_8e26 = (undefined2)lVar3;
  // Data reference: segment 1150 (Data segment - Global data and strings)
  FUN_1000_4f92(pcVar1,pcVar4,pcVar5,pcVar6);
  lVar3 = CONCAT22(DAT_1150_8e28,DAT_1150_8e26);
  // Data reference: segment 1150 (Data segment - Global data and strings)
LAB_1000_1762:
  DAT_1150_8e28 = (undefined2)((ulong)lVar3 >> 0x10);
  // Data reference: segment 1150 (Data segment - Global data and strings)
  DAT_1150_8e26 = (undefined2)lVar3;
  // Data reference: segment 1150 (Data segment - Global data and strings)
  return;
}



