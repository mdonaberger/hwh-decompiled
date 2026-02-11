//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1120:0951_FUN_1120_0951.c
// Function: 1120:0951_FUN_1120_0951
// Address: 1120:0951
// Segment: 1120 - Code segment - Additional system functions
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

/* Function: FUN_1120_0951 at 1120:0951 */

undefined4 * __cdecl16far  // Far call - cross-segment (16-bit) FUN_1120_0951(undefined4 *param_1,long param_2)

{
  char *pcVar1;
  char cVar2;
  char cVar3;
  char cVar4;
  undefined4 *puVar5;
  int iVar6;
  undefined4 uVar7;
  long *plVar8;
  int iVar9;
  int extraout_DX;
  int unaff_BP;
  // Register variable - x86 register passed by caller
  int unaff_SI;
  // Register variable - x86 register passed by caller
  char *pcVar10;
  char *pcVar11;
  undefined2 unaff_SS;
  // Register variable - x86 register passed by caller
  char cVar12;
  undefined2 uVar13;
  undefined2 uVar14;
  char *pcVar15;
  
  pcVar10 = (char *)0x1000;
  FUN_1000_41cb((char *)s_AnimateIdle_____a_>things__1150_114b + 5,unaff_BP + 1);
  // Register variable - x86 register passed by caller
  cVar2 = FUN_1120_06ed((undefined4 *)param_1,param_1._2_2_);
  if (cVar2 != '\0') {
    plVar8 = (long *)((int)(undefined4 *)param_1 + -0x10);
    cVar2 = *(long *)CONCAT22(param_1._2_2_,plVar8) == 0x11111111;
    cVar12 = *(long *)CONCAT22(param_1._2_2_,plVar8) == 0x33333333;
    uVar13 = param_1._2_2_;
    if ((!(bool)cVar2) &&
       (unaff_SI = FUN_1120_07aa((undefined4 *)param_1,param_1._2_2_), unaff_SI == 0)) {
      param_1 = (undefined4 *)0x0;
    }
    if (param_1 != (undefined4 *)0x0) {
      pcVar1 = (char *)(param_2 + 0x10);
      *(long *)0x3bda = *(long *)0x3bda - plVar8[1];
      *(long *)CONCAT22(uVar13,plVar8) = -0x66666667;
      FUN_1120_00e6(plVar8,uVar13);
      if (cVar2 == '\0') {
        pcVar10 = (char *)s_AppEventMessage_1150_11da + 6;
        // String constant reference
        GLOBALUNLOCK(0x1000,unaff_SI);
        // Register variable - x86 register passed by caller
      }
      iVar9 = (int)(undefined4 *)param_1 + -0x10;
      uVar13 = param_1._2_2_;
      if ((cVar12 == '\0') && (pcVar1 < (char *)0x10000)) {
        cVar3 = '\x01';
      }
      else {
        cVar3 = '\0';
      }
      do {
        param_2._0_2_ = (char *)pcVar1;
        if (cVar3 == '\0') {
          if (cVar2 == '\0') {
            iVar9 = unaff_SI;
            iVar6 = GLOBALREALLOC(pcVar10,0,pcVar1);
            if (iVar6 == 0) {
              param_1 = (undefined4 *)0x0;
            }
            else {
              param_1 = (undefined4 *)
                        GLOBALLOCK((char *)s_AppEventMessage_1150_11da + 6,iVar6,iVar9);
                        // String constant reference
            }
            iVar9 = (int)((ulong)param_1 >> 0x10);
            pcVar11 = (char *)s_AppEventMessage_1150_11da + 6;
            // String constant reference
          }
          else {
            uVar14 = 2;
            pcVar15 = pcVar1;
            iVar9 = GLOBALALLOC(pcVar10,pcVar1);
            if (iVar9 == 0) {
              param_1 = (undefined4 *)0x0;
            }
            else {
              pcVar10 = (char *)s_AppEventMessage_1150_11da + 6;
              // String constant reference
              param_1 = (undefined4 *)GLOBALLOCK((char *)s_AppEventMessage_1150_11da + 6,iVar9);
              // String constant reference
              pcVar15 = (char *)CONCAT22(iVar9,pcVar10);
            }
            iVar9 = (int)((ulong)param_1 >> 0x10);
            pcVar11 = (char *)s_AppEventMessage_1150_11da + 6;
            // String constant reference
            if (param_1 != (undefined4 *)0x0) {
              FUN_1120_103c(uVar14,uVar13,param_1,pcVar15);
              pcVar11 = (char *)0x1000;
              FUN_1000_45f7(uVar14,uVar13);
            }
          }
        }
        else if (cVar2 == '\0') {
          pcVar11 = (char *)0x1000;
          uVar14 = 0xa90;
          puVar5 = (undefined4 *)FUN_1000_4598((char *)param_2);
          param_1 = (undefined4 *)CONCAT22(iVar9,puVar5);
          if (param_1 != (undefined4 *)0x0) {
            FUN_1120_103c(pcVar10,uVar13,puVar5,iVar9,uVar14);
            GLOBALUNLOCK(0x1000,unaff_SI);
            // Register variable - x86 register passed by caller
            pcVar11 = (char *)s_AppEventMessage_1150_11da + 6;
            // String constant reference
            GLOBALFREE((char *)s_AppEventMessage_1150_11da + 6,unaff_SI);
            // String constant reference
            // Register variable - x86 register passed by caller
            iVar9 = extraout_DX;
          }
        }
        else {
          pcVar11 = (char *)0x1000;
          puVar5 = (undefined4 *)FUN_1000_45b4((char *)param_2,uVar13);
          param_1 = (undefined4 *)CONCAT22(iVar9,puVar5);
        }
      } while ((param_1 == (undefined4 *)0x0) &&
              (cVar4 = FUN_1120_0452(pcVar1), pcVar10 = pcVar11, cVar4 != '\0'));
      if (param_1 == (undefined4 *)0x0) {
        FUN_1120_02cf();
      }
      else {
        if (cVar12 == '\0') {
          if (cVar3 == '\0') {
            uVar7 = 0x22222222;
          }
          else {
            uVar7 = 0x11111111;
          }
        }
        else {
          uVar7 = 0x33333333;
        }
        *param_1 = uVar7;
        FUN_1120_0098((undefined4 *)param_1,param_1._2_2_);
        ((undefined4 *)param_1)[1] = pcVar1;
        *(undefined4 *)0x3bda = pcVar1 + *(long *)0x3bda;
        if (*(long *)0x3be2 < *(long *)0x3bda) {
          *(undefined4 *)0x3be2 = *(undefined4 *)0x3bda;
        }
        param_1 = (undefined4 *)ZEXT24((undefined4 *)param_1 + 4);
      }
      return (undefined4 *)param_1;
    }
  }
  return (undefined4 *)0x0;
}



