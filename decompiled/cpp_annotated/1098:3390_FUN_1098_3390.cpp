//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1098:3390_FUN_1098_3390.c
// Function: 1098:3390_FUN_1098_3390
// Address: 1098:3390
// Segment: 1098 - Unknown segment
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

/* Function: FUN_1098_3390 at 1098:3390 */

char * __cdecl16far  // Far call - cross-segment (16-bit)
FUN_1098_3390(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4,
             int *param_5)

{
  int *piVar1;
  uint uVar2;
  uint uVar3;
  int iVar4;
  char *pcVar5;
  uint uVar6;
  char *pcVar7;
  undefined2 uVar8;
  long lVar9;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  undefined2 uVar10;
  char *pcVar11;
  bool bVar12;
  uint uVar13;
  char *pcVar14;
  uint uVar15;
  char *pcVar16;
  uint uVar17;
  uint uVar18;
  uint uVar19;
  char *pcVar20;
  
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  pcVar5 = (char *)0x0;
  uVar10 = (undefined2)((ulong)param_5 >> 0x10);
  piVar1 = (int *)param_5;
  uVar8 = param_1;
  uVar2 = CREATECOMPATIBLEDC(0x1000,param_1);
  if (uVar2 != 0) {
    uVar17 = uVar2;
    SETVIEWPORTORGEX((char *)s_AppEventMessage_1150_11da + 6,0,0,-*param_5,-piVar1[1]);
    // String constant reference
    uVar18 = uVar2;
    SELECTPALETTE((char *)s_AppEventMessage_1150_11da + 6,0,param_4);
    // Select palette - Selects logical palette into DC
    // String constant reference
    uVar6 = uVar2;
    REALIZEPALETTE((char *)s_AppEventMessage_1150_11da + 6,uVar2);
    // Realize palette - Maps logical palette to system palette
    // String constant reference
    lVar9 = (long)(int)uVar17;
    if ((int)uVar18 * lVar9 < 0x10001) {
      iVar4 = CREATEBITMAP((char *)s_AppEventMessage_1150_11da + 6,0,0,8,1,uVar17);
      // String constant reference
      uVar8 = (undefined2)lVar9;
      if (iVar4 != 0) {
        uVar15 = uVar2;
        SELECTOBJECT((char *)s_AppEventMessage_1150_11da + 6,uVar2);
        // String constant reference
        uVar3 = uVar2;
        BITBLT();
        uVar17 = uVar2;
        SELECTOBJECT((char *)s_AppEventMessage_1150_11da + 6,uVar2);
        // String constant reference
        pcVar7 = (char *)0x10a8;
        uVar19 = uVar6;
        pcVar5 = (char *)FUN_10a8_054e(uVar18,uVar6,uVar17,uVar3);
        pcVar20 = (char *)CONCAT22(uVar8,pcVar5);
        uVar17 = uVar15;
        if (pcVar20 != (char *)0x0) {
          pcVar7 = (char *)s_AppEventMessage_1150_11da + 6;
          // String constant reference
          GETBITMAPBITS(0x10a8,pcVar5,uVar8,uVar18,uVar19);
          uVar6 = uVar15;
        }
        pcVar5 = (char *)pcVar20;
        DELETEOBJECT(pcVar7,uVar17,uVar6);
      }
    }
    else {
      pcVar7 = (char *)(0x10000 % (sqword)(long)(int)uVar18);
      uVar3 = (uint)(0x10000 / (sqword)(long)(int)uVar18);
      uVar15 = uVar18;
      iVar4 = CREATEBITMAP((char *)s_AppEventMessage_1150_11da + 6,0,0,8,1,uVar3);
      // String constant reference
      if (iVar4 != 0) {
        pcVar16 = (char *)s_AppEventMessage_1150_11da + 6;
        // String constant reference
        pcVar11 = (char *)0x10a8;
        pcVar14 = (char *)s_can_only_run_with_a_256_color_di_1150_3484 + 4;
        // String constant reference
        pcVar5 = (char *)FUN_10a8_054e(uVar18,uVar6);
        pcVar20 = (char *)CONCAT22(pcVar7,pcVar5);
        if (pcVar20 != (char *)0x0) {
          while (pcVar14 = pcVar5, pcVar16 = pcVar7, 0 < (int)uVar17) {
            uVar19 = uVar17;
            if ((int)uVar17 < (int)uVar3) {
              DELETEOBJECT(pcVar11,uVar6,pcVar5,pcVar7);
              pcVar11 = (char *)s_AppEventMessage_1150_11da + 6;
              // String constant reference
              uVar6 = CREATEBITMAP();
              uVar3 = uVar17;
            }
            SELECTOBJECT(pcVar11,uVar6);
            iVar4 = (int)((ulong)((long)(int)uVar15 * (long)(int)uVar3) >> 0x10);
            uVar13 = uVar2;
            BITBLT((char *)s_AppEventMessage_1150_11da + 6,0xcc0020,uVar18,piVar1[1],param_1,uVar3,
            // String constant reference
                   uVar8,uVar18,piVar1[1]);
            SELECTOBJECT((char *)s_AppEventMessage_1150_11da + 6,uVar2);
            // String constant reference
            GETBITMAPBITS((char *)s_AppEventMessage_1150_11da + 6,pcVar5,pcVar7,uVar13,iVar4);
            // String constant reference
            uVar18 = uVar18 + uVar3;
            uVar17 = uVar19 - uVar3;
            bVar12 = CARRY2(uVar13,(uint)pcVar5);
            pcVar5 = pcVar5 + uVar13;
            pcVar7 = pcVar7 + (iVar4 + (uint)bVar12) * 0x100;
            pcVar11 = (char *)s_AppEventMessage_1150_11da + 6;
            // String constant reference
            SETVIEWPORTORGEX();
          }
        }
        pcVar5 = (char *)pcVar20;
        DELETEOBJECT(pcVar11,uVar6,pcVar14,pcVar16);
      }
    }
    DELETEOBJECT((char *)s_AppEventMessage_1150_11da + 6,uVar2);
    // String constant reference
  }
  return pcVar5;
}



