// Ghidra Decompilation: UNMAIN16.DLL
// Total functions: 87
// Format: New Executable (NE)

// ---- Function: entry @ 1000:0000 ----
// Signature: undefined entry()

/* Title:  UNMAIN16.DLL
   Format: New Executable (NE) Windows
   CRC:    00000000
   
   Program Entry Point (CS:IP):   0001:0000
   Initial Stack Pointer (SS:SP): 0000:0000
   Auto Data Segment Index:       0003
   Initial Heap Size:             1000
   Initial Stack Size:            0000
   Minimum Code Swap Size:        0000
   
   Linker Version:  7.1
   Target OS:       Windows
   Windows Version: 3.10
   
   Program Flags:     09
           Single Data
           Protected Mode
   Application Flags: 80
           Library Module
   Other Flags:       00
    */

int __cdecl16far entry(void)

{
  undefined4 *puVar1;
  code *pcVar2;
  int iVar3;
  uint uVar4;
  int in_CX;
  undefined2 unaff_DI;
  undefined4 *puVar5;
  undefined2 unaff_ES;
  undefined2 unaff_CS;
  undefined2 uVar6;
  undefined4 uVar7;
  undefined2 uVar8;
  
                    /* Segment:    1
                       Offset:     00000200
                       Length:     36b1
                       Min Alloc:  36b1
                       Flags:      1d50
                           Code
                           Discardable
                           Moveable
                           Preload
                           Impure (Non-shareable)
                        */
  uVar8 = 0x1010;
  uVar6 = unaff_CS;
  DAT_1010_003b = unaff_DI;
  if (in_CX != 0) {
    uVar6 = 0x1018;
    iVar3 = LOCALINIT(unaff_CS,in_CX,0);
    if (iVar3 == 0) {
      return 0;
    }
  }
  puVar5 = (undefined4 *)&DAT_1010_0fa6;
  for (iVar3 = 0xe2; iVar3 != 0; iVar3 = iVar3 + -1) {
    puVar1 = puVar5;
    puVar5 = (undefined4 *)((int)puVar5 + 1);
    *(undefined *)puVar1 = 0;
  }
  pcVar2 = (code *)swi(0x21);
  DAT_1010_0038 = (*pcVar2)();
  uVar4 = GETWINFLAGS(uVar6);
  if ((uVar4 & 1) != 0) {
    DAT_1010_0032 = 8;
  }
  if ((uVar4 & 0x400) != 0) {
    DAT_1010_0036 = 1;
  }
  DAT_1010_0034 = (uVar4 & 0xe) >> 1;
  if (((DAT_1010_0034 & 4) == 0) && (DAT_1010_0034 != 0)) {
    DAT_1010_0034 = DAT_1010_0034 + 1;
  }
  FUN_1000_0117();
  DAT_1010_005a = 0;
  iVar3 = FUN_1008_0000(uVar6,unaff_ES,in_CX,uVar8,unaff_DI);
  uVar7 = CONCAT22(DAT_1010_0045,DAT_1010_0043);
  if (iVar3 != 0) {
    DAT_1010_0041 = FUN_1000_2a8e(iVar3);
    iVar3 = GETMODULEHANDLE(0x1008,0x47);
    uVar7 = GETPROCADDRESS(0x1018,0x4e,0x1010);
  }
  DAT_1010_0045 = (undefined2)((ulong)uVar7 >> 0x10);
  DAT_1010_0043 = (undefined2)uVar7;
  return iVar3;
}



// ---- Function: FUN_1000_00b3 @ 1000:00b3 ----
// Signature: undefined FUN_1000_00b3()

void __cdecl16far FUN_1000_00b3(void)

{
  FUN_1000_015b();
  return;
}



// ---- Function: FUN_1000_00c5 @ 1000:00c5 ----
// Signature: undefined FUN_1000_00c5()

void __cdecl16far FUN_1000_00c5(void)

{
  return;
}



// ---- Function: FUN_1000_00c6 @ 1000:00c6 ----
// Signature: undefined FUN_1000_00c6()

void __cdecl16far FUN_1000_00c6(void)

{
  return;
}



// ---- Function: FUN_1000_00c7 @ 1000:00c7 ----
// Signature: undefined FUN_1000_00c7(undefined1 param_1)

void __cdecl16far FUN_1000_00c7(void)

{
  code *pcVar1;
  
  pcVar1 = (code *)swi(0x21);
  (*pcVar1)();
  return;
}



// ---- Function: WEP @ 1000:00d1 ----
// Signature: undefined WEP(undefined2 param_1)

undefined2 __stdcall16far WEP(undefined2 param_1)

{
  undefined2 uVar1;
  undefined2 unaff_CS;
  
  if (DAT_1010_005a == 0) {
    unaff_CS = 0x1008;
    uVar1 = FUN_1008_0027(param_1);
    FUN_1000_23d0();
  }
  else {
    uVar1 = 1;
  }
  if (DAT_1010_0041 != 0) {
    (*DAT_1010_0043)(unaff_CS,DAT_1010_0041);
  }
  return uVar1;
}



// ---- Function: FUN_1000_0117 @ 1000:0117 ----
// Signature: undefined FUN_1000_0117()

void __cdecl16near FUN_1000_0117(void)

{
  char cVar1;
  uint uVar2;
  char *pcVar3;
  char *pcVar4;
  char *unaff_SI;
  char *unaff_DI;
  undefined2 unaff_ES;
  undefined2 unaff_CS;
  
  while( true ) {
    uVar2 = 0x100;
    pcVar3 = unaff_DI;
    for (pcVar4 = unaff_SI; pcVar4 != unaff_DI; pcVar4 = pcVar4 + 6) {
      if ((*pcVar4 != -1) && ((byte)pcVar4[1] < uVar2)) {
        uVar2 = (uint)(byte)pcVar4[1];
        pcVar3 = pcVar4;
      }
    }
    if (pcVar3 == unaff_DI) break;
    cVar1 = *pcVar3;
    *pcVar3 = -1;
    if (cVar1 == '\0') {
      unaff_CS = 0x1000;
      (**(code **)(pcVar3 + 2))();
    }
    else {
      (**(code **)(pcVar3 + 2))(unaff_CS);
    }
  }
  return;
}



// ---- Function: FUN_1000_015b @ 1000:015b ----
// Signature: undefined FUN_1000_015b()

void __cdecl16near FUN_1000_015b(void)

{
  char cVar1;
  byte bVar2;
  char *pcVar3;
  char *pcVar4;
  char *unaff_SI;
  char *unaff_DI;
  undefined2 unaff_ES;
  undefined2 unaff_CS;
  
  while( true ) {
    bVar2 = 0;
    pcVar3 = unaff_DI;
    for (pcVar4 = unaff_SI; pcVar4 != unaff_DI; pcVar4 = pcVar4 + 6) {
      if ((*pcVar4 != -1) && (bVar2 <= (byte)pcVar4[1])) {
        bVar2 = pcVar4[1];
        pcVar3 = pcVar4;
      }
    }
    if (pcVar3 == unaff_DI) break;
    cVar1 = *pcVar3;
    *pcVar3 = -1;
    if (cVar1 == '\0') {
      unaff_CS = 0x1000;
      (**(code **)(pcVar3 + 2))();
    }
    else {
      (**(code **)(pcVar3 + 2))(unaff_CS);
    }
  }
  return;
}



// ---- Function: FUN_1000_0210 @ 1000:0210 ----
// Signature: undefined FUN_1000_0210(undefined2 param_1, undefined2 param_2, undefined1 param_3)

char * __cdecl16far FUN_1000_0210(int param_1,undefined2 param_2,char param_3)

{
  char *pcVar1;
  int iVar2;
  undefined4 local_6;
  
  iVar2 = FUN_1000_02fe(param_1,param_2);
  iVar2 = iVar2 + 1;
  local_6 = (char *)CONCAT22(param_2,(char *)(param_1 + iVar2));
  while( true ) {
    if (iVar2 == 0) {
      return (char *)0x0;
    }
    pcVar1 = (char *)local_6 + -1;
    local_6 = (char *)CONCAT22(local_6._2_2_,pcVar1);
    if (*local_6 == param_3) break;
    iVar2 = iVar2 + -1;
  }
  return pcVar1;
}



// ---- Function: FUN_1000_025e @ 1000:025e ----
// Signature: undefined FUN_1000_025e(undefined4 param_1, undefined4 param_2, undefined2 param_3)

undefined2 * __cdecl16far FUN_1000_025e(undefined2 *param_1,undefined2 *param_2,uint param_3)

{
  undefined2 *puVar1;
  undefined2 *puVar2;
  uint uVar3;
  undefined2 *puVar4;
  undefined2 *puVar5;
  undefined2 uVar6;
  undefined2 uVar7;
  
  uVar6 = (undefined2)((ulong)param_1 >> 0x10);
  uVar7 = (undefined2)((ulong)param_2 >> 0x10);
  puVar4 = (undefined2 *)param_2;
  puVar5 = (undefined2 *)param_1;
  for (uVar3 = param_3 >> 1; uVar3 != 0; uVar3 = uVar3 - 1) {
    puVar2 = puVar5;
    puVar5 = puVar5 + 1;
    puVar1 = puVar4;
    puVar4 = puVar4 + 1;
    *puVar2 = *puVar1;
  }
  if ((param_3 & 1) != 0) {
    *(undefined *)puVar5 = *(undefined *)puVar4;
  }
  return (undefined2 *)param_1;
}



// ---- Function: FUN_1000_02fe @ 1000:02fe ----
// Signature: undefined FUN_1000_02fe(undefined4 param_1)

int __cdecl16far FUN_1000_02fe(char *param_1)

{
  char *pcVar1;
  int iVar2;
  uint uVar3;
  char *pcVar4;
  int iVar5;
  
  iVar5 = (int)((ulong)param_1 >> 0x10);
  pcVar4 = (char *)param_1;
  iVar2 = 0;
  if ((iVar5 != 0) || (pcVar4 != (char *)0x0)) {
    uVar3 = 0xffff;
    do {
      if (uVar3 == 0) break;
      uVar3 = uVar3 - 1;
      pcVar1 = pcVar4;
      pcVar4 = pcVar4 + 1;
    } while (*pcVar1 != '\0');
    iVar2 = ~uVar3 - 1;
  }
  return iVar2;
}



// ---- Function: FUN_1000_053e @ 1000:053e ----
// Signature: undefined FUN_1000_053e(undefined2 param_1)

undefined2 FUN_1000_053e(int param_1)

{
  if (param_1 < 0) {
    if (-DAT_1010_0830 == param_1 || -param_1 < DAT_1010_0830) {
      DAT_1010_0030 = -param_1;
      DAT_1010_06ac = 0xffff;
      return 0xffff;
    }
  }
  else if (param_1 < 0x59) goto LAB_1000_0552;
  param_1 = 0x57;
LAB_1000_0552:
  DAT_1010_06ac = param_1;
  DAT_1010_0030 = (int)*(char *)(param_1 + 0x6ae);
  return 0xffff;
}



// ---- Function: FUN_1000_057c @ 1000:057c ----
// Signature: undefined FUN_1000_057c(undefined2 param_1)

undefined2 FUN_1000_057c(undefined2 param_1)

{
  FUN_1000_053e(param_1);
  return param_1;
}



// ---- Function: FUN_1000_0590 @ 1000:0590 ----
// Signature: undefined FUN_1000_0590(undefined2 param_1)

uint __cdecl16far FUN_1000_0590(void)

{
  code *pcVar1;
  uint extraout_DX;
  
  pcVar1 = (code *)swi(0x21);
  (*pcVar1)();
  return extraout_DX & 0x80;
}



// ---- Function: FUN_1000_05a8 @ 1000:05a8 ----
// Signature: undefined FUN_1000_05a8(undefined2 param_1, undefined2 param_2, undefined2 param_3, undefined1 param_4)

void __cdecl16far FUN_1000_05a8(int param_1)

{
  uint *puVar1;
  code *pcVar2;
  undefined2 uVar3;
  int unaff_BP;
  int iVar4;
  bool bVar5;
  
  iVar4 = unaff_BP + 1;
  puVar1 = (uint *)(param_1 * 2 + 0x644);
  bVar5 = false;
  *puVar1 = *puVar1 & 0xfdff;
  pcVar2 = (code *)swi(0x21);
  uVar3 = (*pcVar2)();
  if (bVar5) {
    FUN_1000_053e(uVar3,iVar4);
  }
  return;
}



// ---- Function: FUN_1000_05d8 @ 1000:05d8 ----
// Signature: undefined FUN_1000_05d8()

void FUN_1000_05d8(void)

{
  byte bVar1;
  byte bVar2;
  byte bVar3;
  byte bVar4;
  byte extraout_AH;
  char *unaff_DI;
  undefined2 unaff_ES;
  byte in_AF;
  
  FUN_1000_05df();
  FUN_1000_05e8();
  in_AF = 9 < (extraout_AH + 0x90 & 0xf) | in_AF;
  bVar3 = extraout_AH + 0x90 + in_AF * '\x06';
  bVar2 = 0x90 < (bVar3 & 0xf0) | 0x6f < extraout_AH | in_AF * (0xf9 < bVar3);
  bVar3 = bVar3 + bVar2 * '`';
  bVar1 = bVar3 + 0x40;
  bVar4 = bVar1 + bVar2;
  in_AF = 9 < (bVar4 & 0xf) | in_AF;
  bVar4 = bVar4 + in_AF * '\x06';
  *unaff_DI = bVar4 + (0x90 < (bVar4 & 0xf0) |
                      (0xbf < bVar3 || CARRY1(bVar1,bVar2)) | in_AF * (0xf9 < bVar4)) * '`';
  return;
}



// ---- Function: FUN_1000_05df @ 1000:05df ----
// Signature: undefined FUN_1000_05df()

void FUN_1000_05df(void)

{
  byte bVar1;
  byte bVar2;
  byte bVar3;
  byte bVar4;
  byte extraout_AH;
  char *unaff_DI;
  undefined2 unaff_ES;
  byte in_AF;
  
  FUN_1000_05e8();
  in_AF = 9 < (extraout_AH + 0x90 & 0xf) | in_AF;
  bVar3 = extraout_AH + 0x90 + in_AF * '\x06';
  bVar2 = 0x90 < (bVar3 & 0xf0) | 0x6f < extraout_AH | in_AF * (0xf9 < bVar3);
  bVar3 = bVar3 + bVar2 * '`';
  bVar1 = bVar3 + 0x40;
  bVar4 = bVar1 + bVar2;
  in_AF = 9 < (bVar4 & 0xf) | in_AF;
  bVar4 = bVar4 + in_AF * '\x06';
  *unaff_DI = bVar4 + (0x90 < (bVar4 & 0xf0) |
                      (0xbf < bVar3 || CARRY1(bVar1,bVar2)) | in_AF * (0xf9 < bVar4)) * '`';
  return;
}



// ---- Function: FUN_1000_05e8 @ 1000:05e8 ----
// Signature: undefined FUN_1000_05e8()

void __cdecl16near FUN_1000_05e8(void)

{
  byte bVar1;
  byte bVar2;
  byte in_AL;
  byte bVar4;
  byte bVar5;
  char *unaff_DI;
  undefined2 unaff_ES;
  byte in_AF;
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



// ---- Function: FUN_1000_05f0 @ 1000:05f0 ----
// Signature: undefined FUN_1000_05f0()

void FUN_1000_05f0(void)

{
  undefined2 unaff_SI;
  
  FUN_1000_0654(unaff_SI);
  return;
}



// ---- Function: FUN_1000_060a @ 1000:060a ----
// Signature: undefined FUN_1000_060a()

void __cdecl16near FUN_1000_060a(void)

{
  char *pcVar1;
  int iVar2;
  char *unaff_DI;
  undefined2 unaff_ES;
  
  iVar2 = -1;
  do {
    if (iVar2 == 0) {
      return;
    }
    iVar2 = iVar2 + -1;
    pcVar1 = unaff_DI;
    unaff_DI = unaff_DI + 1;
  } while (*pcVar1 != '\0');
  return;
}



// ---- Function: FUN_1000_0617 @ 1000:0617 ----
// Signature: undefined FUN_1000_0617()

void __cdecl16near FUN_1000_0617(void)

{
  char *pcVar1;
  undefined in_AL;
  int iVar2;
  int unaff_BP;
  undefined *unaff_DI;
  undefined2 unaff_SS;
  
  *unaff_DI = in_AL;
  pcVar1 = (char *)(unaff_BP + -0x14);
  *pcVar1 = *pcVar1 + -1;
  if (*pcVar1 == '\0') {
    iVar2 = (**(code **)(unaff_BP + 0xe))
                      (*(undefined2 *)(unaff_BP + 10),*(undefined2 *)(unaff_BP + 0xc),
                       unaff_DI + (1 - (unaff_BP + -0x96)),unaff_BP + -0x96);
    if (iVar2 == 0) {
      *(undefined2 *)(unaff_BP + -0x16) = 1;
    }
    *(undefined2 *)(unaff_BP + -0x14) = 0x50;
    *(int *)(unaff_BP + -0x12) =
         (int)(unaff_DI + (1 - (unaff_BP + -0x96)) + *(int *)(unaff_BP + -0x12));
  }
  return;
}



// ---- Function: FUN_1000_0620 @ 1000:0620 ----
// Signature: undefined FUN_1000_0620()

void __cdecl16near FUN_1000_0620(void)

{
  int iVar1;
  int unaff_BP;
  int unaff_DI;
  int iVar2;
  undefined2 unaff_SS;
  
  iVar2 = unaff_DI - (unaff_BP + -0x96);
  iVar1 = (**(code **)(unaff_BP + 0xe))
                    (*(undefined2 *)(unaff_BP + 10),*(undefined2 *)(unaff_BP + 0xc),iVar2,
                     unaff_BP + -0x96);
  if (iVar1 == 0) {
    *(undefined2 *)(unaff_BP + -0x16) = 1;
  }
  *(undefined2 *)(unaff_BP + -0x14) = 0x50;
  *(int *)(unaff_BP + -0x12) = *(int *)(unaff_BP + -0x12) + iVar2;
  return;
}



// ---- Function: FUN_1000_0654 @ 1000:0654 ----
// Signature: undefined FUN_1000_0654()

/* WARNING (jumptable): Unable to track spacebase fully for stack */

undefined2 FUN_1000_0654(void)

{
  char *pcVar1;
  uint *puVar2;
  undefined *puVar3;
  char cVar4;
  undefined2 *puVar5;
  uint uVar6;
  int *piVar7;
  char cVar8;
  char cVar9;
  uint *puVar10;
  uint uVar11;
  byte bVar14;
  int iVar12;
  int iVar13;
  int extraout_DX;
  int extraout_DX_00;
  int extraout_DX_01;
  int iVar15;
  int unaff_BP;
  char *pcVar16;
  char *pcVar17;
  char *pcVar18;
  int *piVar19;
  undefined *puVar20;
  uint *puVar21;
  int *piVar22;
  undefined2 uVar23;
  uint uVar24;
  uint unaff_SS;
  
  *(int *)(unaff_BP + -4) = unaff_BP + -0x96;
LAB_1000_065d:
  pcVar18 = *(char **)(unaff_BP + -4);
LAB_1000_0660:
  uVar23 = (undefined2)((ulong)*(char **)(unaff_BP + 6) >> 0x10);
  pcVar16 = (char *)*(char **)(unaff_BP + 6);
LAB_1000_0663:
  pcVar17 = pcVar16 + 1;
  cVar9 = *pcVar16;
  if (cVar9 == '\0') goto LAB_1000_0a63;
  if (cVar9 == '%') {
    *(char **)(unaff_BP + -0x10) = pcVar17;
    pcVar1 = pcVar17;
    pcVar17 = pcVar16 + 2;
    cVar9 = *pcVar1;
    if (cVar9 != '%') goto code_r0x10000687;
  }
  *pcVar18 = cVar9;
  pcVar18 = pcVar18 + 1;
  pcVar1 = (char *)(unaff_BP + -0x14);
  cVar9 = *pcVar1;
  *pcVar1 = *pcVar1 + -1;
  pcVar16 = pcVar17;
  if (*pcVar1 == '\0' || SBORROW1(cVar9,'\x01') != *pcVar1 < '\0') {
    FUN_1000_0620();
  }
  goto LAB_1000_0663;
code_r0x10000687:
  *(char **)(unaff_BP + -4) = pcVar18;
  uVar11 = 0;
  *(undefined2 *)(unaff_BP + -0xe) = 0;
  *(undefined2 *)(unaff_BP + -2) = 0x20;
  *(undefined *)(unaff_BP + -0xb) = 0;
  *(undefined2 *)(unaff_BP + -8) = 0xffff;
  *(undefined2 *)(unaff_BP + -10) = 0xffff;
  do {
    if (0x5f < (byte)(cVar9 - 0x20U)) goto switchD_1000_06c1_caseD_13;
    cVar4 = *(char *)((byte)(cVar9 - 0x20U) + 0x70f);
    cVar8 = cVar4 * '\x02';
    bVar14 = (byte)(uVar11 >> 8);
    uVar24 = unaff_SS;
    switch(cVar4) {
    case '\0':
      if (bVar14 != 0) goto switchD_1000_06c1_caseD_13;
      if (*(char *)(unaff_BP + -0xb) != '+') {
        *(char *)(unaff_BP + -0xb) = cVar9;
      }
      break;
    case '\x01':
      if (bVar14 != 0) goto switchD_1000_06c1_caseD_13;
      *(uint *)(unaff_BP + -2) = *(uint *)(unaff_BP + -2) | 1;
      break;
    case '\x02':
      iVar15 = **(int **)(unaff_BP + 4);
      *(int *)(unaff_BP + 4) = *(int *)(unaff_BP + 4) + 2;
      if (bVar14 < 2) {
        if (iVar15 < 0) {
          iVar15 = -iVar15;
          *(uint *)(unaff_BP + -2) = *(uint *)(unaff_BP + -2) | 2;
        }
        *(int *)(unaff_BP + -8) = iVar15;
        uVar11 = 0x300;
      }
      else {
        if (bVar14 != 4) goto switchD_1000_06c1_caseD_13;
        *(int *)(unaff_BP + -10) = iVar15;
        uVar11 = 0x500;
      }
      break;
    case '\x03':
      if (bVar14 != 0) goto switchD_1000_06c1_caseD_13;
      *(uint *)(unaff_BP + -2) = *(uint *)(unaff_BP + -2) | 2;
      break;
    case '\x04':
      if (3 < bVar14) goto switchD_1000_06c1_caseD_13;
      uVar11 = 0x400;
      *(int *)(unaff_BP + -10) = *(int *)(unaff_BP + -10) + 1;
      break;
    case '\x05':
switchD_1000_06c1_caseD_5:
      if (bVar14 < 3) {
        uVar11 = 0x200;
        LOCK();
        iVar15 = *(int *)(unaff_BP + -8);
        *(int *)(unaff_BP + -8) = (int)(char)(cVar9 + -0x30);
        UNLOCK();
        if (-1 < iVar15) {
          *(int *)(unaff_BP + -8) = *(int *)(unaff_BP + -8) + iVar15 * 10;
        }
      }
      else {
        if (bVar14 != 4) {
switchD_1000_06c1_caseD_13:
          pcVar18 = *(char **)(unaff_BP + -0x10);
          uVar23 = *(undefined2 *)(unaff_BP + 8);
          do {
            FUN_1000_0617();
            pcVar1 = pcVar18;
            pcVar18 = pcVar18 + 1;
          } while (*pcVar1 != '\0');
LAB_1000_0a63:
          if (*(char *)(unaff_BP + -0x14) < 'P') {
            FUN_1000_0620();
          }
          if (*(int *)(unaff_BP + -0x16) == 0) {
            uVar23 = *(undefined2 *)(unaff_BP + -0x12);
          }
          else {
            uVar23 = 0xffff;
          }
          return uVar23;
        }
        LOCK();
        iVar15 = *(int *)(unaff_BP + -10);
        *(int *)(unaff_BP + -10) = (int)(char)(cVar9 + -0x30);
        UNLOCK();
        if (iVar15 != 0) {
          *(int *)(unaff_BP + -10) = *(int *)(unaff_BP + -10) + iVar15 * 10;
        }
      }
      break;
    case '\x06':
      *(uint *)(unaff_BP + -2) = *(uint *)(unaff_BP + -2) | 0x10;
      goto LAB_1000_06f9;
    case '\a':
      *(uint *)(unaff_BP + -2) = *(uint *)(unaff_BP + -2) | 0x100;
    case '\b':
      *(uint *)(unaff_BP + -2) = *(uint *)(unaff_BP + -2) & 0xffef;
      goto LAB_1000_06f9;
    case '\t':
      if (bVar14 != 0) goto switchD_1000_06c1_caseD_5;
      if ((*(uint *)(unaff_BP + -2) & 2) == 0) {
        *(uint *)(unaff_BP + -2) = *(uint *)(unaff_BP + -2) | 8;
        uVar11 = 0x100;
      }
      break;
    case '\n':
      goto switchD_1000_06c1_caseD_a;
    case '\v':
      uVar23 = CONCAT11(8,cVar8);
      goto LAB_1000_07ae;
    case '\f':
      uVar23 = CONCAT11(10,cVar8);
      goto LAB_1000_07ae;
    case '\r':
      uVar23 = CONCAT11(0x10,cVar9 + -0x17);
LAB_1000_07ae:
      *(undefined *)(unaff_BP + -0xb) = 0;
      *(char *)(unaff_BP + -5) = cVar9;
      iVar12 = 0;
      *(undefined *)(unaff_BP + -6) = 0;
      piVar22 = *(int **)(unaff_BP + 4);
      iVar15 = *piVar22;
      goto LAB_1000_07d2;
    case '\x0e':
      *(char *)(unaff_BP + -5) = cVar9;
      *(char **)(unaff_BP + 6) = pcVar17;
      puVar20 = (undefined *)(unaff_BP + -0x46);
      puVar5 = (undefined2 *)*(int *)(unaff_BP + 4);
      uVar23 = *puVar5;
      *(undefined2 **)(unaff_BP + 4) = puVar5 + 1;
      if ((*(uint *)(unaff_BP + -2) & 0x20) != 0) {
        *(undefined2 **)(unaff_BP + 4) = puVar5 + 2;
        FUN_1000_05d8(uVar23);
        puVar3 = puVar20;
        puVar20 = (undefined *)(unaff_BP + -0x45);
        *puVar3 = 0x3a;
      }
      FUN_1000_05d8();
      *puVar20 = 0;
      *(undefined *)(unaff_BP + -6) = 0;
      *(uint *)(unaff_BP + -2) = *(uint *)(unaff_BP + -2) & 0xfffb;
      puVar21 = (uint *)(unaff_BP + -0x46);
      uVar11 = (int)puVar20 - (int)puVar21;
      goto LAB_1000_0913;
    case '\x0f':
      *(char **)(unaff_BP + 6) = pcVar17;
      *(char *)(unaff_BP + -5) = cVar9;
      uVar11 = *(uint *)(unaff_BP + -10);
      if ((int)uVar11 < 0) {
        uVar11 = 6;
      }
      uVar6 = *(uint *)(unaff_BP + -2);
      if ((*(uint *)(unaff_BP + -2) & 0x100) == 0) {
        *(int *)(unaff_BP + 4) = *(int *)(unaff_BP + 4) + 8;
        uVar23 = 6;
      }
      else {
        uVar23 = 8;
        *(int *)(unaff_BP + 4) = *(int *)(unaff_BP + 4) + 10;
      }
      thunk_FUN_1000_1c19(uVar23,uVar6 & 1,cVar9,unaff_BP + -0x45);
      puVar21 = (uint *)(unaff_BP + -0x45);
      goto LAB_1000_0913;
    case '\x10':
      *(char **)(unaff_BP + 6) = pcVar17;
      *(char *)(unaff_BP + -5) = cVar9;
      uVar11 = **(uint **)(unaff_BP + 4);
      *(int *)(unaff_BP + 4) = *(int *)(unaff_BP + 4) + 2;
      puVar21 = (uint *)(unaff_BP + -0x45);
      *puVar21 = uVar11 & 0xff;
      uVar11 = 1;
      goto LAB_1000_0956;
    case '\x11':
      *(char **)(unaff_BP + 6) = pcVar17;
      *(char *)(unaff_BP + -5) = cVar9;
      if ((*(uint *)(unaff_BP + -2) & 0x20) == 0) {
                    /* WARNING: Load size is inaccurate */
        puVar21 = *(uint **)*(undefined2 *)(unaff_BP + 4);
        *(int *)(unaff_BP + 4) = *(int *)(unaff_BP + 4) + 2;
        uVar24 = 0x1010;
        puVar10 = puVar21;
      }
      else {
        puVar2 = *(uint **)*(undefined2 *)(unaff_BP + 4);
        uVar24 = (uint)((ulong)puVar2 >> 0x10);
        puVar21 = (uint *)puVar2;
        *(int *)(unaff_BP + 4) = *(int *)(unaff_BP + 4) + 4;
        puVar10 = (uint *)(uVar24 | (uint)puVar21);
      }
      if (puVar10 == (uint *)0x0) {
        uVar24 = 0x1010;
        puVar21 = (uint *)0x708;
      }
      FUN_1000_060a();
      if (*(uint *)(unaff_BP + -10) < uVar11) {
        uVar11 = *(uint *)(unaff_BP + -10);
      }
      goto LAB_1000_0956;
    case '\x12':
      *(char **)(unaff_BP + 6) = pcVar17;
      if ((*(uint *)(unaff_BP + -2) & 0x20) == 0) {
                    /* WARNING: Load size is inaccurate */
        piVar22 = *(int **)*(undefined2 *)(unaff_BP + 4);
        *(int *)(unaff_BP + 4) = *(int *)(unaff_BP + 4) + 2;
        uVar23 = 0x1010;
      }
      else {
        piVar7 = *(int **)*(undefined2 *)(unaff_BP + 4);
        uVar23 = (undefined2)((ulong)piVar7 >> 0x10);
        piVar22 = (int *)piVar7;
        *(int *)(unaff_BP + 4) = *(int *)(unaff_BP + 4) + 4;
      }
      *piVar22 = (uint)(byte)(0x50 - *(char *)(unaff_BP + -0x14)) + *(int *)(unaff_BP + -0x12);
      if ((*(uint *)(unaff_BP + -2) & 0x10) != 0) {
        piVar22[1] = 0;
      }
      goto LAB_1000_065d;
    default:
      goto switchD_1000_06c1_caseD_13;
    case '\x16':
      *(uint *)(unaff_BP + -2) = *(uint *)(unaff_BP + -2) & 0xffdf;
      goto LAB_1000_06f9;
    case '\x17':
      *(uint *)(unaff_BP + -2) = *(uint *)(unaff_BP + -2) | 0x20;
LAB_1000_06f9:
      uVar11 = 0x500;
    }
    pcVar1 = pcVar17;
    pcVar17 = pcVar17 + 1;
    cVar9 = *pcVar1;
  } while( true );
switchD_1000_06c1_caseD_a:
  uVar23 = CONCAT11(10,cVar8);
  *(undefined *)(unaff_BP + -6) = 1;
  *(char *)(unaff_BP + -5) = cVar9;
  piVar22 = *(int **)(unaff_BP + 4);
  iVar15 = *piVar22;
  iVar12 = iVar15 >> 0xf;
LAB_1000_07d2:
  piVar19 = piVar22 + 1;
  *(char **)(unaff_BP + 6) = pcVar17;
  if ((*(uint *)(unaff_BP + -2) & 0x10) != 0) {
    iVar12 = *piVar19;
    piVar19 = piVar22 + 2;
  }
  *(int **)(unaff_BP + 4) = piVar19;
  puVar21 = (uint *)(unaff_BP + -0x45);
  if ((iVar15 == 0) && (iVar12 == 0)) {
    if (*(int *)(unaff_BP + -10) != 0) goto LAB_1000_0803;
    *(char *)puVar21 = '\0';
  }
  else {
    *(uint *)(unaff_BP + -2) = *(uint *)(unaff_BP + -2) | 4;
LAB_1000_0803:
    FUN_1000_1aea(uVar23,*(undefined *)(unaff_BP + -6),(char)((uint)uVar23 >> 8),puVar21,unaff_SS,
                  iVar15,iVar12);
  }
  if (*(int *)(unaff_BP + -10) < 0) {
LAB_1000_0913:
    if (((*(uint *)(unaff_BP + -2) & 8) != 0) && (0 < *(int *)(unaff_BP + -8))) goto LAB_1000_0921;
  }
  else {
LAB_1000_0921:
    FUN_1000_060a();
    if (*(char *)puVar21 == '-') {
      uVar11 = uVar11 - 1;
    }
    if (extraout_DX - uVar11 != 0 && (int)uVar11 <= extraout_DX) {
      *(int *)(unaff_BP + -0xe) = extraout_DX - uVar11;
    }
  }
  if (*(char *)puVar21 != '-') {
    if (*(char *)(unaff_BP + -0xb) == '\0') goto LAB_1000_0953;
    puVar21 = (uint *)((int)puVar21 + -1);
    *(char *)puVar21 = *(char *)(unaff_BP + -0xb);
  }
  if ((0 < *(int *)(unaff_BP + -0xe)) && (uVar11 = *(uint *)(unaff_BP + -10), (int)uVar11 < 0)) {
    *(int *)(unaff_BP + -0xe) = *(int *)(unaff_BP + -0xe) + -1;
  }
LAB_1000_0953:
  FUN_1000_060a();
LAB_1000_0956:
  pcVar18 = *(char **)(unaff_BP + -4);
  iVar15 = *(int *)(unaff_BP + -8);
  if ((*(uint *)(unaff_BP + -2) & 5) == 5) {
    cVar9 = *(char *)(unaff_BP + -5);
    if (cVar9 == 'o') {
      if (*(int *)(unaff_BP + -0xe) < 1) {
        *(undefined2 *)(unaff_BP + -0xe) = 1;
      }
    }
    else if ((cVar9 == 'x') || (cVar9 == 'X')) {
      *(uint *)(unaff_BP + -2) = *(uint *)(unaff_BP + -2) | 0x40;
      iVar15 = iVar15 + -2;
      piVar7 = (int *)(unaff_BP + -0xe);
      iVar12 = *piVar7;
      *piVar7 = *piVar7 + -2;
      if (SBORROW2(iVar12,2) != *piVar7 < 0) {
        *(undefined2 *)(unaff_BP + -0xe) = 0;
      }
    }
  }
  iVar12 = uVar11 + *(int *)(unaff_BP + -0xe);
  if ((*(uint *)(unaff_BP + -2) & 2) == 0) {
    for (; iVar12 < iVar15; iVar15 = iVar15 + -1) {
      FUN_1000_0617();
    }
  }
  if ((*(uint *)(unaff_BP + -2) & 0x40) != 0) {
    FUN_1000_0617();
    FUN_1000_0617();
  }
  iVar13 = *(int *)(unaff_BP + -0xe);
  if (0 < iVar13) {
    iVar12 = iVar12 - iVar13;
    iVar15 = iVar15 - iVar13;
    cVar9 = *(char *)puVar21;
    if (((cVar9 == '-') || (cVar9 == ' ')) || (cVar9 == '+')) {
      puVar21 = (uint *)((int)puVar21 + 1);
      FUN_1000_0617();
      iVar12 = iVar12 + -1;
      iVar15 = iVar15 + -1;
      iVar13 = extraout_DX_00;
    }
    for (; iVar13 != 0; iVar13 = iVar13 + -1) {
      FUN_1000_0617();
      iVar12 = extraout_DX_01;
    }
  }
  if (iVar12 != 0) {
    iVar15 = iVar15 - iVar12;
    do {
      puVar2 = puVar21;
      puVar21 = (uint *)((int)puVar21 + 1);
      *pcVar18 = *(char *)puVar2;
      pcVar18 = pcVar18 + 1;
      pcVar1 = (char *)(unaff_BP + -0x14);
      cVar9 = *pcVar1;
      *pcVar1 = *pcVar1 + -1;
      if (*pcVar1 == '\0' || SBORROW1(cVar9,'\x01') != *pcVar1 < '\0') {
        FUN_1000_0620();
      }
      iVar12 = iVar12 + -1;
    } while (iVar12 != 0);
  }
  if (0 < iVar15) {
    do {
      FUN_1000_0617();
      iVar15 = iVar15 + -1;
    } while (iVar15 != 0);
  }
  goto LAB_1000_0660;
}



// ---- Function: FUN_1000_0ab2 @ 1000:0ab2 ----
// Signature: undefined FUN_1000_0ab2(undefined4 param_1, undefined2 param_2)

undefined2 __cdecl16far FUN_1000_0ab2(int *param_1)

{
  int iVar1;
  int iVar2;
  int iVar3;
  
  if (((uint)(int *)param_1 | param_1._2_2_) == 0) {
    FUN_1000_0b8c();
  }
  else {
    if ((int *)((int *)param_1)[9] != (int *)param_1) {
      return 0xffff;
    }
    if (*param_1 < 0) {
      iVar2 = ((int *)param_1)[3] + *param_1 + 1;
      *param_1 = *param_1 - iVar2;
      iVar3 = ((int *)param_1)[5];
      iVar1 = ((int *)param_1)[4];
      ((int *)param_1)[7] = iVar3;
      ((int *)param_1)[6] = iVar1;
      iVar3 = FUN_1000_1476((int)*(char *)((int *)param_1 + 2),iVar1,iVar3,iVar2);
      if ((iVar3 != iVar2) && ((*(byte *)((int)(int *)param_1 + 3) & 2) == 0)) {
        ((int *)param_1)[1] = ((int *)param_1)[1] | 0x10;
        return 0xffff;
      }
    }
    else if (((*(byte *)((int *)param_1 + 1) & 8) != 0) ||
            ((((int *)param_1)[7] == param_1._2_2_ &&
             (((int *)param_1)[6] == (int)(int *)param_1 + 5)))) {
      *param_1 = 0;
      if ((((int *)param_1)[7] == param_1._2_2_) && (((int *)param_1)[6] == (int)(int *)param_1 + 5)
         ) {
        iVar3 = ((int *)param_1)[4];
        ((int *)param_1)[7] = ((int *)param_1)[5];
        ((int *)param_1)[6] = iVar3;
      }
    }
  }
  return 0;
}



// ---- Function: FUN_1000_0b8c @ 1000:0b8c ----
// Signature: undefined FUN_1000_0b8c()

int __cdecl16far FUN_1000_0b8c(void)

{
  int iVar1;
  int iVar2;
  int iVar3;
  int *piVar4;
  undefined2 uVar5;
  int local_a;
  int local_8;
  int *local_6;
  
  local_a = 0;
  local_8 = DAT_1010_0642;
  local_6 = (int *)(s_Unlock_Hollywood_must_be_run_fro_1010_01fd + 0x5d);
  while (local_8 != 0) {
    uVar5 = (undefined2)((ulong)local_6 >> 0x10);
    piVar4 = (int *)local_6;
    if (*local_6 < 0) {
      iVar2 = piVar4[3] + *local_6 + 1;
      *local_6 = *local_6 - iVar2;
      iVar3 = piVar4[5];
      iVar1 = piVar4[4];
      piVar4[7] = iVar3;
      piVar4[6] = iVar1;
      iVar3 = FUN_1000_1476((int)*(char *)(piVar4 + 2),iVar1,iVar3,iVar2);
      if (iVar3 != iVar2) {
        if ((*(byte *)((int)piVar4 + 3) & 2) == 0) {
          piVar4[1] = piVar4[1] | 0x10;
        }
      }
      local_a = local_a + 1;
    }
    local_6 = (int *)CONCAT22(uVar5,piVar4 + 10);
    local_8 = local_8 + -1;
  }
  return local_a;
}



// ---- Function: FUN_1000_0c6a @ 1000:0c6a ----
// Signature: undefined FUN_1000_0c6a(undefined4 param_1)

int FUN_1000_0c6a(uint *param_1)

{
  char *pcVar1;
  int iVar2;
  int iVar3;
  uint uVar4;
  uint *puVar5;
  undefined2 uVar6;
  undefined4 local_8;
  int local_4;
  
  uVar6 = (undefined2)((ulong)param_1 >> 0x10);
  puVar5 = (uint *)param_1;
  if ((int)*param_1 < 0) {
    iVar2 = puVar5[3] + *param_1 + 1;
  }
  else {
    uVar4 = (int)*param_1 >> 0xf;
    iVar2 = (*param_1 ^ uVar4) - uVar4;
  }
  local_4 = iVar2;
  if ((*(byte *)(puVar5 + 1) & 0x40) == 0) {
    local_8 = (char *)CONCAT22(puVar5[7],(char *)puVar5[6]);
    if ((int)*param_1 < 0) {
      while (iVar3 = iVar2 + -1, iVar2 != 0) {
        local_8 = (char *)CONCAT22(local_8._2_2_,(char *)local_8 + -1);
        iVar2 = iVar3;
        if (*local_8 == '\n') {
          local_4 = local_4 + 1;
        }
      }
    }
    else {
      while (pcVar1 = local_8, iVar3 = iVar2 + -1, iVar2 != 0) {
        local_8 = (char *)CONCAT22(local_8._2_2_,(char *)local_8 + 1);
        iVar2 = iVar3;
        if (*pcVar1 == '\n') {
          local_4 = local_4 + 1;
        }
      }
    }
  }
  return local_4;
}



// ---- Function: FUN_1000_0ee6 @ 1000:0ee6 ----
// Signature: undefined FUN_1000_0ee6(undefined1 param_1, undefined4 param_2)

void __cdecl16far FUN_1000_0ee6(char param_1,int *param_2)

{
  *param_2 = *param_2 + -1;
  FUN_1000_0f0a((int)param_1,(int *)param_2,param_2._2_2_);
  return;
}



// ---- Function: FUN_1000_0f0a @ 1000:0f0a ----
// Signature: undefined FUN_1000_0f0a(undefined1 param_1, undefined4 param_2)

uint __cdecl16far FUN_1000_0f0a(byte param_1,int *param_2)

{
  byte *pbVar1;
  int iVar2;
  undefined2 uVar3;
  
  DAT_1010_0fb0 = param_1;
  uVar3 = (undefined2)((ulong)param_2 >> 0x10);
  if (*param_2 < -1) {
    *param_2 = *param_2 + 1;
    iVar2 = ((int *)param_2)[7];
    pbVar1 = (byte *)((int *)param_2)[6];
    ((int *)param_2)[6] = ((int *)param_2)[6] + 1;
    *pbVar1 = DAT_1010_0fb0;
    if (((*(byte *)((int *)param_2 + 1) & 8) == 0) ||
       ((DAT_1010_0fb0 != 10 && (DAT_1010_0fb0 != 0xd)))) goto LAB_1000_1091;
    iVar2 = FUN_1000_0ab2((int *)param_2,uVar3);
  }
  else {
    if (((*(byte *)((int *)param_2 + 1) & 0x90) != 0) || ((*(byte *)((int *)param_2 + 1) & 2) == 0))
    {
      ((int *)param_2)[1] = ((int *)param_2)[1] | 0x10;
      return 0xffff;
    }
    ((int *)param_2)[1] = ((int *)param_2)[1] | 0x100;
    if (((int *)param_2)[3] == 0) {
      if ((*(byte *)(*(char *)((int *)param_2 + 2) * 2 + 0x645) & 8) != 0) {
        FUN_1000_05a8((int)*(char *)((int *)param_2 + 2),0,0,2);
      }
      if (((((DAT_1010_0fb0 == 10) && ((*(byte *)((int *)param_2 + 1) & 0x40) == 0)) &&
           (iVar2 = FUN_1000_18b2((int)*(char *)((int *)param_2 + 2),0xa40,0x1010,1), iVar2 != 1))
          || (iVar2 = FUN_1000_18b2((int)*(char *)((int *)param_2 + 2),0xfb0,0x1010,1), iVar2 != 1))
         && ((*(byte *)((int)(int *)param_2 + 3) & 2) == 0)) {
        ((int *)param_2)[1] = ((int *)param_2)[1] | 0x10;
        return 0xffff;
      }
      goto LAB_1000_1091;
    }
    if ((*param_2 != 0) && (iVar2 = FUN_1000_0ab2((int *)param_2,uVar3), iVar2 != 0)) {
      return 0xffff;
    }
    *param_2 = -((int *)param_2)[3];
    iVar2 = ((int *)param_2)[7];
    pbVar1 = (byte *)((int *)param_2)[6];
    ((int *)param_2)[6] = ((int *)param_2)[6] + 1;
    *pbVar1 = DAT_1010_0fb0;
    if (((*(byte *)((int *)param_2 + 1) & 8) == 0) ||
       ((DAT_1010_0fb0 != 10 && (DAT_1010_0fb0 != 0xd)))) goto LAB_1000_1091;
    iVar2 = FUN_1000_0ab2((int *)param_2,uVar3);
  }
  if (iVar2 != 0) {
    return 0xffff;
  }
LAB_1000_1091:
  return (uint)DAT_1010_0fb0;
}



// ---- Function: FUN_1000_10b4 @ 1000:10b4 ----
// Signature: undefined FUN_1000_10b4(undefined4 param_1, undefined2 param_2, undefined4 param_3)

/* WARNING: Type propagation algorithm not settling */

uint FUN_1000_10b4(int *param_1,uint param_2,byte *param_3)

{
  byte bVar1;
  byte *pbVar2;
  byte *pbVar3;
  int iVar4;
  uint uVar5;
  uint uVar6;
  int *piVar7;
  undefined2 uVar8;
  
  uVar6 = param_2;
  uVar8 = (undefined2)((ulong)param_1 >> 0x10);
  piVar7 = (int *)param_1;
  if ((*(byte *)(piVar7 + 1) & 8) == 0) {
    if ((*(byte *)(piVar7 + 1) & 0x40) == 0) {
      if (piVar7[3] != 0) {
        do {
          if (param_2 == 0) {
            return uVar6;
          }
          iVar4 = *param_1;
          *param_1 = *param_1 + 1;
          if (SCARRY2(iVar4,1) == *param_1 < 0) {
            uVar5 = FUN_1000_0ee6(*param_3,piVar7,uVar8);
          }
          else {
            iVar4 = piVar7[7];
            pbVar2 = (byte *)piVar7[6];
            piVar7[6] = piVar7[6] + 1;
            bVar1 = *param_3;
            *pbVar2 = bVar1;
            uVar5 = (uint)bVar1;
          }
          param_3 = (byte *)CONCAT22(param_3._2_2_,(byte *)param_3 + 1);
          param_2 = param_2 - 1;
        } while (uVar5 != 0xffff);
        return 0;
      }
      uVar6 = FUN_1000_1476((int)*(char *)(piVar7 + 2),(byte *)param_3,param_3._2_2_,param_2);
    }
    else if (piVar7[3] == 0) {
      if ((*(byte *)(*(char *)(piVar7 + 2) * 2 + 0x645) & 8) != 0) {
        FUN_1000_05a8((int)*(char *)(piVar7 + 2),0,0,2);
      }
      uVar6 = FUN_1000_18b2((int)*(char *)(piVar7 + 2),(byte *)param_3,param_3._2_2_,param_2);
    }
    else {
      if (param_2 <= (uint)piVar7[3]) {
        if (SCARRY2(*param_1,param_2) == (int)(*param_1 + param_2) < 0) {
          if (*param_1 == 0) {
            *param_1 = -1 - piVar7[3];
          }
          else {
            iVar4 = FUN_1000_0ab2(piVar7,uVar8);
            if (iVar4 != 0) {
              return 0;
            }
          }
        }
        FUN_1000_025e(piVar7[6],piVar7[7],(byte *)param_3,param_3._2_2_,param_2);
        *param_1 = *param_1 + param_2;
        piVar7[6] = piVar7[6] + param_2;
        return param_2;
      }
      if ((*param_1 != 0) && (iVar4 = FUN_1000_0ab2(piVar7,uVar8), iVar4 != 0)) {
        return 0;
      }
      if ((*(byte *)(*(char *)(piVar7 + 2) * 2 + 0x645) & 8) != 0) {
        FUN_1000_05a8((int)*(char *)(piVar7 + 2),0,0,2);
      }
      uVar6 = FUN_1000_18b2((int)*(char *)(piVar7 + 2),(byte *)param_3,param_3._2_2_,param_2);
    }
    if (uVar6 == param_2) {
      return param_2;
    }
  }
  else {
    do {
      pbVar3 = param_3;
      if (param_2 == 0) {
        return uVar6;
      }
      param_3 = (byte *)CONCAT22(param_3._2_2_,(byte *)param_3 + 1);
      iVar4 = FUN_1000_0f0a((int)(char)*pbVar3,piVar7,uVar8);
      param_2 = param_2 - 1;
    } while (iVar4 != -1);
  }
  return 0;
}



// ---- Function: FUN_1000_1429 @ 1000:1429 ----
// Signature: undefined FUN_1000_1429(undefined4 param_1, undefined2 param_2, undefined2 param_3, undefined param_4)

void __cdecl16far FUN_1000_1429(undefined *param_1,undefined2 param_2,undefined2 param_3)

{
  *param_1 = 0;
  FUN_1000_05f0(&stack0x000c,param_2,param_3,&param_1);
  return;
}



// ---- Function: FUN_1000_1476 @ 1000:1476 ----
// Signature: undefined FUN_1000_1476(undefined2 param_1, undefined2 param_2, undefined2 param_3, undefined2 param_4)

int __cdecl16far FUN_1000_1476(uint param_1,char *param_2,undefined2 param_3,int param_4)

{
  char *pcVar1;
  uint *puVar2;
  char *pcVar3;
  char *pcVar4;
  int iVar5;
  undefined2 unaff_SS;
  char local_92 [130];
  undefined4 local_10;
  char local_b;
  int local_a;
  char *local_8;
  undefined2 uVar6;
  int local_4;
  
  if (param_1 < DAT_1010_0642) {
    if (param_4 + 1U < 2) {
      iVar5 = 0;
    }
    else {
      if ((*(byte *)(param_1 * 2 + 0x645) & 8) != 0) {
        FUN_1000_05a8(param_1,0,0,2);
      }
      if ((*(byte *)(param_1 * 2 + 0x645) & 0x40) == 0) {
        iVar5 = FUN_1000_18b2(param_1,param_2,param_3,param_4);
      }
      else {
        puVar2 = (uint *)(param_1 * 2 + 0x644);
        *puVar2 = *puVar2 & 0xfdff;
        local_10 = (char *)CONCAT22(param_3,param_2);
        local_a = param_4;
        do {
          _local_8 = (char *)CONCAT22(unaff_SS,local_92);
          do {
            pcVar4 = local_10;
            if (local_a == 0) {
              local_4 = (int)local_8 - (int)local_92;
              if (local_4 == 0) {
                return param_4;
              }
              iVar5 = FUN_1000_18b2(param_1,local_92);
              if (iVar5 == local_4) {
                return param_4;
              }
              if (iVar5 == -1) {
                return -1;
              }
              iVar5 = param_4 + iVar5;
              goto LAB_1000_15cd;
            }
            local_a = local_a + -1;
            local_10 = (char *)CONCAT22(local_10._2_2_,(char *)local_10 + 1);
            local_b = *pcVar4;
            if (local_b == '\n') {
              *_local_8 = '\r';
              uVar6 = (undefined2)((ulong)_local_8 >> 0x10);
              _local_8 = (char *)CONCAT22(uVar6,local_8 + 1);
            }
            *_local_8 = local_b;
            pcVar3 = local_8 + 1;
            uVar6 = (undefined2)((ulong)_local_8 >> 0x10);
            _local_8 = (char *)CONCAT22(uVar6,pcVar3);
            pcVar1 = local_92;
          } while ((pcVar3 < pcVar1) ||
                  ((pcVar3 >= pcVar1 && ((uint)((int)pcVar3 - (int)pcVar1) < 0x80))));
          local_4 = (int)pcVar3 - (int)local_92;
          iVar5 = FUN_1000_18b2(param_1,local_92);
        } while (iVar5 == local_4);
        if (iVar5 == -1) {
          iVar5 = -1;
        }
        else {
          iVar5 = (param_4 - local_a) + iVar5;
LAB_1000_15cd:
          iVar5 = iVar5 - local_4;
        }
      }
    }
  }
  else {
    iVar5 = FUN_1000_053e(6);
  }
  return iVar5;
}



// ---- Function: FUN_1000_1624 @ 1000:1624 ----
// Signature: undefined FUN_1000_1624(undefined4 param_1, undefined1 param_2, undefined2 param_3)

undefined2 __cdecl16far FUN_1000_1624(void)

{
  code *pcVar1;
  undefined2 uVar2;
  int unaff_BP;
  int iVar3;
  undefined in_CF;
  undefined2 param_3;
  
  iVar3 = unaff_BP + 1;
  pcVar1 = (code *)swi(0x21);
  uVar2 = (*pcVar1)();
  if ((bool)in_CF) {
    param_3 = FUN_1000_053e(uVar2,iVar3);
  }
  return param_3;
}



// ---- Function: FUN_1000_1648 @ 1000:1648 ----
// Signature: undefined FUN_1000_1648(undefined2 param_1)

undefined2 __cdecl16far FUN_1000_1648(int param_1)

{
  code *pcVar1;
  undefined2 uVar2;
  int unaff_BP;
  int iVar3;
  undefined in_CF;
  
  iVar3 = unaff_BP + 1;
  pcVar1 = (code *)swi(0x21);
  uVar2 = (*pcVar1)();
  if ((bool)in_CF) {
    uVar2 = FUN_1000_053e(uVar2,iVar3);
  }
  else {
    *(undefined2 *)(param_1 * 2 + 0x644) = 0;
    uVar2 = 0;
  }
  return uVar2;
}



// ---- Function: FUN_1000_1680 @ 1000:1680 ----
// Signature: undefined FUN_1000_1680(undefined2 param_1, undefined4 param_2)

void FUN_1000_1680(void)

{
  code *pcVar1;
  undefined2 uVar2;
  undefined in_CF;
  
  pcVar1 = (code *)swi(0x21);
  uVar2 = (*pcVar1)();
  if ((bool)in_CF) {
    FUN_1000_053e(uVar2);
  }
  return;
}



// ---- Function: FUN_1000_169f @ 1000:169f ----
// Signature: undefined FUN_1000_169f(undefined2 param_1)

void FUN_1000_169f(void)

{
  code *pcVar1;
  
  pcVar1 = (code *)swi(0x21);
  (*pcVar1)();
  return;
}



// ---- Function: FUN_1000_16b5 @ 1000:16b5 ----
// Signature: undefined FUN_1000_16b5(undefined2 param_1, undefined2 param_2, undefined2 param_3, undefined2 param_4)

int __cdecl16far FUN_1000_16b5(undefined2 param_1,undefined2 param_2,uint param_3,uint param_4)

{
  undefined2 uVar1;
  byte bVar2;
  int iVar3;
  uint uVar4;
  uint uVar5;
  uint local_4;
  
  uVar1 = DAT_1010_0030;
  if ((param_3 & 0xc000) == 0) {
    param_3 = param_3 | DAT_1010_06a8 & 0xc000;
  }
  local_4 = FUN_1000_1624(param_1,param_2,0);
  if ((local_4 == 0xffff) && (iVar3 = DAT_1010_06ac, DAT_1010_06ac != 2)) {
LAB_1000_1752:
    iVar3 = FUN_1000_053e(iVar3);
    return iVar3;
  }
  DAT_1010_0030 = uVar1;
  if ((param_3 & 0x100) != 0) {
    param_4 = param_4 & DAT_1010_06aa;
    if ((param_4 & 0x180) == 0) {
      FUN_1000_053e(1);
    }
    if (local_4 == 0xffff) {
      local_4 = (uint)((param_4 & 0x80) == 0);
      if ((param_3 & 0xf0) == 0) {
        iVar3 = FUN_1000_1680(local_4,param_1,param_2);
        if (iVar3 < 0) {
          return iVar3;
        }
        goto LAB_1000_17fa;
      }
      iVar3 = FUN_1000_1680(0,param_1,param_2);
      if (iVar3 < 0) {
        return iVar3;
      }
      FUN_1000_1648(iVar3);
    }
    else if ((param_3 & 0x400) != 0) {
      iVar3 = 0x50;
      goto LAB_1000_1752;
    }
  }
  iVar3 = FUN_1000_1844(param_1,param_2,param_3);
  if (-1 < iVar3) {
    bVar2 = FUN_1000_193a(iVar3,0);
    if ((bVar2 & 0x80) == 0) {
      if ((param_3 & 0x200) != 0) {
        FUN_1000_169f(iVar3);
      }
    }
    else {
      uVar4 = param_3 | 0x2000;
      uVar5 = param_3 & 0x8000;
      param_3 = uVar4;
      if (uVar5 != 0) {
        FUN_1000_193a(iVar3,1,bVar2 | 0x20,0);
      }
    }
    if ((((local_4 & 1) != 0) && ((param_3 & 0x100) != 0)) && ((param_3 & 0xf0) != 0)) {
      FUN_1000_1624(param_1,param_2,1,1);
    }
  }
LAB_1000_17fa:
  if (-1 < iVar3) {
    DAT_1010_0baa = 0x1000;
    DAT_1010_0ba8 = 0x524;
    if ((param_3 & 0x300) == 0) {
      uVar4 = 0;
    }
    else {
      uVar4 = 0x1000;
    }
    if ((local_4 & 1) == 0) {
      uVar5 = 0x100;
    }
    else {
      uVar5 = 0;
    }
    *(uint *)(iVar3 * 2 + 0x644) = uVar4 | param_3 & 0xf8ff | uVar5;
  }
  return iVar3;
}



// ---- Function: FUN_1000_1844 @ 1000:1844 ----
// Signature: undefined FUN_1000_1844(undefined4 param_1, undefined2 param_2)

int __cdecl16far FUN_1000_1844(undefined2 param_1,undefined2 param_2_00,uint param_2)

{
  code *pcVar1;
  int iVar2;
  undefined2 unaff_SI;
  bool bVar3;
  
  bVar3 = false;
  pcVar1 = (code *)swi(0x21);
  iVar2 = (*pcVar1)();
  if (bVar3) {
    iVar2 = FUN_1000_053e(iVar2);
  }
  else {
    *(uint *)(iVar2 * 2 + 0x644) = param_2 & 0xb8ff | 0x8000;
  }
  return iVar2;
}



// ---- Function: FUN_1000_18b2 @ 1000:18b2 ----
// Signature: undefined FUN_1000_18b2(undefined2 param_1, undefined2 param_2, undefined2 param_3, undefined2 param_4)

undefined2 __cdecl16far
FUN_1000_18b2(int param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4)

{
  uint *puVar1;
  code *pcVar2;
  int iVar3;
  bool bVar4;
  undefined2 uVar5;
  undefined2 uVar6;
  
  if ((*(byte *)(param_1 * 2 + 0x644) & 1) == 0) {
    if ((((uint)DAT_1010_0a4a | DAT_1010_0a4c) != 0) && (iVar3 = FUN_1000_0590(param_1), iVar3 != 0)
       ) {
      (*DAT_1010_0a4a)();
      return param_4;
    }
    bVar4 = false;
    uVar6 = 0x1010;
    pcVar2 = (code *)swi(0x21);
    uVar5 = (*pcVar2)();
    if (!bVar4) {
      puVar1 = (uint *)(param_1 * 2 + 0x644);
      *puVar1 = *puVar1 | 0x1000;
      return uVar5;
    }
  }
  else {
    uVar5 = 5;
  }
  uVar5 = FUN_1000_053e(uVar5);
  return uVar5;
}



// ---- Function: FUN_1000_193a @ 1000:193a ----
// Signature: undefined FUN_1000_193a(undefined2 param_1, undefined2 param_2, undefined2 param_3, undefined2 param_4, undefined2 param_5)

undefined2 __cdecl16far FUN_1000_193a(undefined2 param_1,int param_2)

{
  code *pcVar1;
  undefined2 uVar2;
  bool bVar3;
  undefined4 uVar4;
  
  switch(param_2) {
  case 0:
  case 6:
  case 7:
  case 8:
  case 9:
  case 10:
  case 0xe:
  case 0xf:
    bVar3 = false;
    break;
  default:
    bVar3 = true;
  }
  if (((!bVar3) || (DAT_1010_0032 == 0)) || (bVar3 = (bool)verr(), bVar3)) {
    pcVar1 = (code *)swi(0x21);
    uVar4 = (*pcVar1)();
    uVar2 = (undefined2)uVar4;
    if (param_2 == 0) {
      uVar2 = (int)((ulong)uVar4 >> 0x10);
    }
  }
  else {
    uVar2 = FUN_1000_053e(0x13);
  }
  return uVar2;
}



// ---- Function: FUN_1000_1ad2 @ 1000:1ad2 ----
// Signature: undefined FUN_1000_1ad2()

undefined4 __cdecl16near FUN_1000_1ad2(void)

{
  uint in_AX;
  int in_CX;
  int in_DX;
  uint in_BX;
  
  if (in_DX != 0) {
    in_DX = in_DX * in_BX;
  }
  if (in_CX != 0) {
    in_DX = in_CX * in_AX + in_DX;
  }
  return CONCAT22((int)((ulong)in_AX * (ulong)in_BX >> 0x10) + in_DX,
                  (int)((ulong)in_AX * (ulong)in_BX));
}



// ---- Function: FUN_1000_1aea @ 1000:1aea ----
// Signature: undefined FUN_1000_1aea(undefined1 param_1, undefined1 param_2, undefined2 param_3, undefined4 param_4, undefined2 param_5, undefined2 param_6)

char * FUN_1000_1aea(char param_1,char param_2,uint param_3,char *param_4,uint param_5,uint param_6)

{
  char *pcVar1;
  byte bVar2;
  ulong uVar3;
  char cVar4;
  int iVar5;
  byte *pbVar6;
  char *pcVar7;
  undefined2 uVar8;
  undefined2 unaff_SS;
  bool bVar9;
  byte local_24 [34];
  
  uVar8 = (undefined2)((ulong)param_4 >> 0x10);
  pcVar7 = (char *)param_4;
  if ((param_3 < 0x25) && (1 < (byte)param_3)) {
    if (((int)param_6 < 0) && (param_2 != '\0')) {
      *param_4 = '-';
      pcVar7 = pcVar7 + 1;
      bVar9 = param_5 != 0;
      param_5 = -param_5;
      param_6 = -(uint)bVar9 - param_6;
    }
    pbVar6 = local_24;
    if (param_6 == 0) goto LAB_1000_1b34;
    do {
      uVar3 = (ulong)param_6;
      param_6 = param_6 / param_3;
      uVar3 = uVar3 % (ulong)param_3 << 0x10 | (ulong)param_5;
      param_5 = (uint)(uVar3 / param_3);
      *pbVar6 = (byte)(uVar3 % (ulong)param_3);
      pbVar6 = pbVar6 + 1;
    } while (param_6 != 0);
    while (param_5 != 0) {
LAB_1000_1b34:
      *pbVar6 = (byte)(param_5 % param_3);
      pbVar6 = pbVar6 + 1;
      param_5 = param_5 / param_3;
    }
    iVar5 = (int)pbVar6 - (int)local_24;
    do {
      pbVar6 = pbVar6 + -1;
      bVar2 = *pbVar6;
      if (bVar2 < 10) {
        cVar4 = bVar2 + 0x30;
      }
      else {
        cVar4 = (bVar2 - 10) + param_1;
      }
      pcVar1 = pcVar7;
      pcVar7 = pcVar7 + 1;
      *pcVar1 = cVar4;
      iVar5 = iVar5 + -1;
    } while (iVar5 != 0);
  }
  *pcVar7 = '\0';
  return param_4;
}



// ---- Function: FUN_1000_1b6a @ 1000:1b6a ----
// Signature: undefined FUN_1000_1b6a(undefined2 param_1, undefined2 param_2, undefined2 param_3)

void FUN_1000_1b6a(undefined2 param_1,undefined2 param_2,undefined2 param_3)

{
  FUN_1000_1aea(0x61,0,10,param_1,param_2,param_3,0);
  return;
}



// ---- Function: FUN_1000_1c19 @ 1000:1c19 ----
// Signature: undefined FUN_1000_1c19()

void __cdecl16near FUN_1000_1c19(void)

{
  char *pcVar1;
  char *pcVar2;
  int iVar3;
  char *pcVar4;
  char *pcVar5;
  
  pcVar4 = (char *)s_print_scanf___floating_point_for_1010_0b50;
  pcVar5 = (char *)s_print_scanf___floating_point_for_1010_0b50 + 5;
  for (iVar3 = 5; iVar3 != 0; iVar3 = iVar3 + -1) {
    pcVar2 = pcVar5;
    pcVar5 = pcVar5 + 1;
    pcVar1 = pcVar4;
    pcVar4 = pcVar4 + 1;
    *pcVar2 = *pcVar1;
  }
  FUN_1000_2a66(0xb55,3);
  return;
}



// ---- Function: thunk_FUN_1000_1c19 @ 1000:1c37 ----
// Signature: undefined thunk_FUN_1000_1c19()

void __cdecl16near thunk_FUN_1000_1c19(void)

{
                    /* WARNING: Could not recover jumptable at 0x10001c37. Too many branches */
                    /* WARNING: Treating indirect jump as call */
  (*DAT_1010_0f6e)();
  return;
}



// ---- Function: FUN_1000_1c3e @ 1000:1c3e ----
// Signature: undefined FUN_1000_1c3e()

/* WARNING: Unable to track spacebase fully for stack */

uint __cdecl16far FUN_1000_1c3e(void)

{
  undefined *in_AX;
  uint uVar1;
  undefined2 unaff_SS;
  undefined2 in_stack_00000000;
  undefined2 in_stack_00000002;
  
  if ((in_AX < &stack0x0004) &&
     (uVar1 = -((int)in_AX - (int)&stack0x0004),
     *(int *)0xa + 0x440U <= uVar1 && -(*(int *)0xa + 0x440U) != (int)in_AX - (int)&stack0x0004)) {
    *(undefined2 *)(uVar1 - 2) = in_stack_00000002;
    *(undefined2 *)(uVar1 - 4) = in_stack_00000000;
    return uVar1;
  }
  FUN_1000_2a66(0xb80);
  return 0xfb2;
}



// ---- Function: FUN_1000_1fa5 @ 1000:1fa5 ----
// Signature: undefined FUN_1000_1fa5()

void __cdecl16far FUN_1000_1fa5(void)

{
  undefined2 in_AX;
  undefined2 uVar1;
  int iVar2;
  undefined2 in_DX;
  undefined2 unaff_CS;
  int unaff_SS;
  
  uVar1 = 2;
  if (unaff_SS != 0x1010) {
    uVar1 = 0x2002;
  }
  iVar2 = GLOBALALLOC(unaff_CS,in_AX,in_DX);
  if (iVar2 != 0) {
    GLOBALLOCK(0x1018,iVar2,uVar1);
  }
  return;
}



// ---- Function: FUN_1000_2281 @ 1000:2281 ----
// Signature: undefined FUN_1000_2281(undefined4 param_1, undefined4 param_2)

void FUN_1000_2281(undefined2 *param_1,undefined2 *param_2)

{
  undefined2 *puVar1;
  undefined2 *puVar2;
  uint in_CX;
  uint uVar3;
  undefined2 *puVar4;
  undefined2 *puVar5;
  undefined2 uVar6;
  undefined2 uVar7;
  
  uVar7 = (undefined2)((ulong)param_1 >> 0x10);
  puVar4 = (undefined2 *)param_1;
  uVar6 = (undefined2)((ulong)param_2 >> 0x10);
  puVar5 = (undefined2 *)param_2;
  for (uVar3 = in_CX >> 1; uVar3 != 0; uVar3 = uVar3 - 1) {
    puVar2 = puVar5;
    puVar5 = puVar5 + 1;
    puVar1 = puVar4;
    puVar4 = puVar4 + 1;
    *puVar2 = *puVar1;
  }
  for (uVar3 = (uint)((in_CX & 1) != 0); uVar3 != 0; uVar3 = uVar3 - 1) {
    puVar2 = puVar5;
    puVar5 = (undefined2 *)((int)puVar5 + 1);
    puVar1 = puVar4;
    puVar4 = (undefined2 *)((int)puVar4 + 1);
    *(undefined *)puVar2 = *(undefined *)puVar1;
  }
  return;
}



// ---- Function: FUN_1000_2320 @ 1000:2320 ----
// Signature: undefined FUN_1000_2320()

void __cdecl16far FUN_1000_2320(void)

{
  return;
}



// ---- Function: FUN_1000_2325 @ 1000:2325 ----
// Signature: undefined FUN_1000_2325(undefined2 param_1, undefined2 param_2, undefined2 param_3)

void FUN_1000_2325(undefined2 param_1,int param_2,int param_3)

{
  code **ppcVar1;
  int iVar2;
  undefined2 unaff_CS;
  int unaff_SS;
  
  FUN_1000_2a88();
  if (param_3 == 0) {
    if (unaff_SS != 0x1010) {
      unaff_CS = 0x1018;
      iVar2 = GETMODULEUSAGE();
      if ((1 < iVar2) || (DAT_1010_0bac != 0)) goto code_r0x1000237a;
    }
    DAT_1010_0bac = 1;
    while (DAT_1010_0b9e != 0) {
      DAT_1010_0b9e = DAT_1010_0b9e + -1;
      ppcVar1 = (code **)(DAT_1010_0b9e * 4 + 0xfb8);
      (**ppcVar1)(unaff_CS);
    }
    FUN_1000_00b3();
    (*DAT_1010_0ba0)(unaff_CS);
  }
code_r0x1000237a:
  FUN_1000_00c6();
  FUN_1000_00c5();
  if (param_2 == 0) {
    if (param_3 == 0) {
      (*DAT_1010_0ba4)(unaff_CS);
      (*DAT_1010_0ba8)(unaff_CS);
    }
    FUN_1000_00c7(param_1);
  }
  return;
}



// ---- Function: FUN_1000_23bb @ 1000:23bb ----
// Signature: undefined FUN_1000_23bb(undefined2 param_1)

void __cdecl16far FUN_1000_23bb(undefined2 param_1)

{
  FUN_1000_2325(param_1,0,1);
  return;
}



// ---- Function: FUN_1000_23d0 @ 1000:23d0 ----
// Signature: undefined FUN_1000_23d0()

void __cdecl16far FUN_1000_23d0(void)

{
  FUN_1000_2325(0,1,0);
  return;
}



// ---- Function: FUN_1000_287e @ 1000:287e ----
// Signature: undefined FUN_1000_287e()

undefined2 __cdecl16far FUN_1000_287e(void)

{
  int unaff_BP;
  undefined2 local_a;
  char local_8;
  char local_7;
  undefined local_6;
  undefined local_5;
  undefined local_4;
  undefined local_3;
  int iStack_2;
  
  iStack_2 = unaff_BP + 1;
  FUN_1000_2a96(&local_a);
  FUN_1000_2aaf(&local_6);
  FUN_1000_1429(0x103c,0x1010,0xd40,0x1010,(int)local_7,(int)local_8,local_a,local_5,local_6,local_3
                ,local_4);
  return 0x103c;
}



// ---- Function: FUN_1000_28e0 @ 1000:28e0 ----
// Signature: undefined FUN_1000_28e0(undefined2 param_1, undefined2 param_2, undefined2 param_3, undefined2 param_4)

void __cdecl16far
FUN_1000_28e0(undefined2 param_1,undefined2 param_2,undefined2 param_3,undefined2 param_4)

{
  int iVar1;
  undefined2 uVar2;
  undefined2 uVar3;
  undefined2 in_DX;
  
  iVar1 = FUN_1000_16b5(param_1,param_2,0x4944,0x180);
  if (iVar1 != -1) {
    uVar2 = FUN_1000_287e();
    FUN_1000_05a8(iVar1,0,0,2);
    uVar3 = FUN_1000_02fe(uVar2,in_DX);
    FUN_1000_18b2(iVar1,uVar2,in_DX,uVar3);
    uVar2 = FUN_1000_02fe(param_3,param_4);
    FUN_1000_18b2(iVar1,param_3,param_4,uVar2);
    FUN_1000_18b2(iVar1,0xd63,0x1010,1);
    FUN_1000_1648(iVar1);
  }
  return;
}



// ---- Function: FUN_1000_2996 @ 1000:2996 ----
// Signature: undefined FUN_1000_2996()

undefined2 __cdecl16far FUN_1000_2996(void)

{
  undefined2 uVar1;
  int unaff_BP;
  undefined2 unaff_SS;
  int local_4;
  int iStack_2;
  
  iStack_2 = unaff_BP + 1;
  local_4 = 0;
  GETCURRENTTASK();
  ENUMTASKWINDOWS(0x1018,&local_4,unaff_SS,0x297f,0x1000);
  if (local_4 == 0) {
    uVar1 = 0x1000;
  }
  else {
    uVar1 = 0x2000;
  }
  return uVar1;
}



// ---- Function: FUN_1000_29cd @ 1000:29cd ----
// Signature: undefined FUN_1000_29cd(undefined2 param_1, undefined2 param_2)

/* WARNING: Globals starting with '_' overlap smaller symbols at the same address */

void __cdecl16far FUN_1000_29cd(undefined2 param_1,undefined2 param_2)

{
  uint uVar1;
  uint in_DX;
  undefined2 unaff_CS;
  int local_6;
  uint local_4;
  
  uVar1 = FUN_1000_0210(DAT_1010_0bce,DAT_1010_0bd0,0x5c);
  if ((uVar1 | in_DX) == 0) {
    local_4 = DAT_1010_0bd0;
    local_6 = DAT_1010_0bce;
  }
  else {
    local_6 = uVar1 + 1;
    local_4 = in_DX;
  }
  if (((uint)DAT_1010_0d3c | DAT_1010_0d3e) == 0) {
    uVar1 = FUN_1000_2996(local_6,local_4,param_1,param_2,0);
    MESSAGEBOX(unaff_CS,uVar1 | 0x10,local_6,local_4,param_1,param_2);
  }
  else if ((((DAT_1010_0d3e != 0xffff) || (DAT_1010_0d3c != (char *)0xffff)) &&
           (((uint)DAT_1010_0d3c | DAT_1010_0d3e) != 0)) && (*_DAT_1010_0d3c != '\0')) {
    FUN_1000_28e0(DAT_1010_0d3c,DAT_1010_0d3e,param_1,param_2);
  }
  return;
}



// ---- Function: FUN_1000_2a66 @ 1000:2a66 ----
// Signature: undefined FUN_1000_2a66(undefined2 param_1, undefined2 param_2, undefined2 param_3)

void __cdecl16far FUN_1000_2a66(undefined2 param_1,undefined2 param_2,undefined2 param_3)

{
  FUN_1000_29cd(param_1,param_2);
  FUN_1000_23bb(param_3);
  return;
}



// ---- Function: FUN_1000_2a88 @ 1000:2a88 ----
// Signature: undefined FUN_1000_2a88()

void __cdecl16far FUN_1000_2a88(void)

{
  return;
}



// ---- Function: FUN_1000_2a8e @ 1000:2a8e ----
// Signature: undefined FUN_1000_2a8e()

undefined2 __cdecl16far FUN_1000_2a8e(void)

{
  return 0;
}



// ---- Function: FUN_1000_2a96 @ 1000:2a96 ----
// Signature: undefined FUN_1000_2a96(undefined4 param_1)

void __cdecl16far FUN_1000_2a96(undefined2 *param_1)

{
  code *pcVar1;
  undefined2 in_CX;
  undefined2 extraout_DX;
  
  pcVar1 = (code *)swi(0x21);
  (*pcVar1)();
  *param_1 = in_CX;
  ((undefined2 *)param_1)[1] = extraout_DX;
  return;
}



// ---- Function: FUN_1000_2aaf @ 1000:2aaf ----
// Signature: undefined FUN_1000_2aaf(undefined4 param_1)

void __cdecl16far FUN_1000_2aaf(undefined2 *param_1)

{
  code *pcVar1;
  undefined2 in_CX;
  undefined2 extraout_DX;
  
  pcVar1 = (code *)swi(0x21);
  (*pcVar1)();
  *param_1 = in_CX;
  ((undefined2 *)param_1)[1] = extraout_DX;
  return;
}



// ---- Function: FUN_1000_2e76 @ 1000:2e76 ----
// Signature: undefined FUN_1000_2e76(undefined2 param_1, undefined2 param_2, undefined2 param_3, undefined2 param_4, undefined2 param_5, undefined2 param_6)

/* WARNING: Removing unreachable block (ram,0x10002ffa) */

long __cdecl16near
FUN_1000_2e76(uint param_1,int param_2,int param_3,int param_4,int param_5,int param_6)

{
  int iVar1;
  long lVar2;
  long lVar3;
  
  if (((int)param_1 < 0x46) || (0x8a < (int)param_1)) {
    lVar2 = -1;
  }
  else {
    param_4 = param_4 + (param_5 + param_6 / 0x3c) / 0x3c;
    param_3 = param_3 + param_4 / 0x18;
    while( true ) {
      param_1 = param_1 + param_2 / 0xc;
      param_2 = param_2 % 0xc;
      if (param_3 < *(char *)(param_2 + 0xe06)) break;
      if (((param_1 & 3) == 0) && (param_2 == 1)) {
        if (param_3 < 0x1d) break;
        param_3 = param_3 + -0x1d;
      }
      else {
        param_3 = param_3 - *(char *)(param_2 + 0xe06);
      }
      param_2 = param_2 + 1;
    }
    FUN_1000_1ad2();
    lVar2 = FUN_1000_1ad2();
    lVar3 = FUN_1000_1ad2();
    lVar2 = lVar2 + lVar3;
    lVar3 = FUN_1000_1ad2();
    lVar2 = lVar2 + lVar3 + (long)(param_6 % 0x3c) + CONCAT22(DAT_1010_0f5a,DAT_1010_0f58);
    if ((DAT_1010_0f5c != 0) &&
       (iVar1 = FUN_1000_35c7(param_1 - 0x46,param_2 + 1,param_3,param_4 % 0x18), iVar1 != 0)) {
      lVar2 = CONCAT22((int)((ulong)lVar2 >> 0x10) - (uint)((uint)lVar2 < 0xe10),(uint)lVar2 - 0xe10
                      );
    }
    if (lVar2 < 1) {
      lVar2 = -1;
    }
  }
  return lVar2;
}



// ---- Function: FUN_1000_35c7 @ 1000:35c7 ----
// Signature: undefined FUN_1000_35c7(undefined2 param_1, undefined2 param_2, undefined2 param_3, undefined1 param_4)

undefined2 FUN_1000_35c7(int param_1,uint param_2,uint param_3,byte param_4)

{
  int iVar1;
  uint uVar2;
  uint local_4;
  
  if (param_2 == 0) {
    local_4 = param_3;
    if ((0x3a < param_3) && ((param_1 + 0x46U & 3) == 0)) {
      local_4 = param_3 - 1;
    }
    param_2 = 0;
    while (*(uint *)(param_2 * 2 + 0xf36) <= local_4) {
      param_2 = param_2 + 1;
    }
  }
  else {
    param_3 = param_3 + *(int *)((param_2 - 1) * 2 + 0xf36);
    if ((3 < param_2) && ((param_1 + 0x46U & 3) == 0)) {
      param_3 = param_3 + 1;
    }
  }
  if (3 < param_2) {
    if (param_2 != 4) {
      if (10 < param_2) {
        return 0;
      }
      if (param_2 != 10) {
        return 1;
      }
    }
    if ((param_1 < 0x11) || (param_2 != 4)) {
      iVar1 = *(int *)(param_2 * 2 + 0xf36);
    }
    else {
      iVar1 = *(int *)(param_2 * 2 + 0xf34) + 7;
    }
    if ((param_1 + 0x7b2U & 3) != 0) {
      iVar1 = iVar1 + -1;
    }
    uVar2 = iVar1 - (param_1 * 0x16d + (param_1 + 1 >> 2) + iVar1 + 4U) % 7;
    if (param_2 == 4) {
      if ((uVar2 < param_3) || ((param_3 == uVar2 && (1 < param_4)))) {
        return 1;
      }
    }
    else {
      if (param_3 < uVar2) {
        return 1;
      }
      if ((param_3 == uVar2) && (param_4 < 2)) {
        return 1;
      }
    }
  }
  return 0;
}



// ---- Function: FUN_1008_0000 @ 1008:0000 ----
// Signature: undefined FUN_1008_0000(undefined2 param_1)

undefined2 __stdcall16far FUN_1008_0000(undefined2 param_1_00,undefined2 param_2,int param_1)

{
  int unaff_BP;
  
                    /* Segment:    2
                       Offset:     00003e00
                       Length:     10e0
                       Min Alloc:  10e0
                       Flags:      1d50
                           Code
                           Discardable
                           Moveable
                           Preload
                           Impure (Non-shareable)
                        */
  FUN_1000_1c3e(0x1010,unaff_BP + 1);
  if (param_1 != 0) {
    UNLOCKSEGMENT(0x1000,0xffff);
  }
  return 1;
}



// ---- Function: FUN_1008_0027 @ 1008:0027 ----
// Signature: undefined FUN_1008_0027()

undefined2 __stdcall16far FUN_1008_0027(void)

{
  int unaff_BP;
  
  FUN_1000_1c3e(0x1010,unaff_BP + 1);
  return 1;
}



// ---- Function: _SCRIPTMAIN @ 1008:0056 ----
// Signature: undefined _SCRIPTMAIN(undefined4 param_1, undefined4 param_2)

void __cdecl16far _SCRIPTMAIN(undefined4 *param_1,undefined4 *param_2)

{
  undefined4 *puVar1;
  int unaff_BP;
  undefined2 uVar2;
  
  FUN_1000_1c3e(0x1010,unaff_BP + 1);
  DAT_1010_0fa6 = *param_1;
  DAT_1010_0faa = ((undefined4 *)param_1)[1];
  uVar2 = (undefined2)((ulong)param_2 >> 0x10);
  puVar1 = (undefined4 *)param_2;
  if (puVar1[2] == -0x7c) {
    FUN_1008_108e(puVar1,uVar2);
  }
  *param_2 = 0x6a;
  puVar1[1] = 0x5c4;
  puVar1[2] = 0x7c;
  *(undefined2 *)((int)puVar1 + 0x2a) = 0x1008;
  *(undefined2 *)(puVar1 + 10) = 0x41;
  return;
}



// ---- Function: FUN_1008_108e @ 1008:108e ----
// Signature: undefined FUN_1008_108e(undefined4 param_1)

void __cdecl16far FUN_1008_108e(undefined4 param_1)

{
  int iVar1;
  int unaff_BP;
  undefined2 uVar2;
  
  FUN_1000_1c3e(0x1010,unaff_BP + 1);
  uVar2 = (undefined2)((ulong)param_1 >> 0x10);
  iVar1 = (int)param_1;
  *(undefined2 *)(iVar1 + 0x16) = 0x1008;
  *(undefined2 *)(iVar1 + 0x14) = 0x1060;
  *(undefined2 *)(iVar1 + 0x72) = 0x1008;
  *(undefined2 *)(iVar1 + 0x70) = 0xcd3;
  *(undefined2 *)(iVar1 + 0x76) = 0x1008;
  *(undefined2 *)(iVar1 + 0x74) = 0xd6d;
  *(undefined2 *)(iVar1 + 0x7a) = 0x1008;
  *(undefined2 *)(iVar1 + 0x78) = 0xdea;
  return;
}



// ---- Function: LOCALINIT @ 1018:0000 ----
// Signature: undefined LOCALINIT()

/* WARNING: Control flow encountered bad instruction data */

void LOCALINIT(void)

{
                    /* WARNING: Bad instruction - Truncating control flow here */
  halt_baddata();
}



// ---- Function: GLOBALALLOC @ 1018:0004 ----
// Signature: undefined GLOBALALLOC()

/* WARNING: Control flow encountered bad instruction data */

void GLOBALALLOC(void)

{
                    /* WARNING: Bad instruction - Truncating control flow here */
  halt_baddata();
}



// ---- Function: GLOBALREALLOC @ 1018:0008 ----
// Signature: undefined GLOBALREALLOC()

/* WARNING: Control flow encountered bad instruction data */

void GLOBALREALLOC(void)

{
                    /* WARNING: Bad instruction - Truncating control flow here */
  halt_baddata();
}



// ---- Function: GLOBALFREE @ 1018:000c ----
// Signature: undefined GLOBALFREE()

/* WARNING: Control flow encountered bad instruction data */

void GLOBALFREE(void)

{
                    /* WARNING: Bad instruction - Truncating control flow here */
  halt_baddata();
}



// ---- Function: GLOBALLOCK @ 1018:0010 ----
// Signature: undefined GLOBALLOCK()

/* WARNING: Control flow encountered bad instruction data */

void GLOBALLOCK(void)

{
                    /* WARNING: Bad instruction - Truncating control flow here */
  halt_baddata();
}



// ---- Function: GLOBALUNLOCK @ 1018:0014 ----
// Signature: undefined GLOBALUNLOCK()

/* WARNING: Control flow encountered bad instruction data */

void GLOBALUNLOCK(void)

{
                    /* WARNING: Bad instruction - Truncating control flow here */
  halt_baddata();
}



// ---- Function: GLOBALSIZE @ 1018:0018 ----
// Signature: undefined GLOBALSIZE()

/* WARNING: Control flow encountered bad instruction data */

void GLOBALSIZE(void)

{
                    /* WARNING: Bad instruction - Truncating control flow here */
  halt_baddata();
}



// ---- Function: GLOBALHANDLE @ 1018:001c ----
// Signature: undefined GLOBALHANDLE()

/* WARNING: Control flow encountered bad instruction data */

void GLOBALHANDLE(void)

{
                    /* WARNING: Bad instruction - Truncating control flow here */
  halt_baddata();
}



// ---- Function: UNLOCKSEGMENT @ 1018:0020 ----
// Signature: undefined UNLOCKSEGMENT()

/* WARNING: Control flow encountered bad instruction data */

void UNLOCKSEGMENT(void)

{
                    /* WARNING: Bad instruction - Truncating control flow here */
  halt_baddata();
}



// ---- Function: GETCURRENTTASK @ 1018:0024 ----
// Signature: undefined GETCURRENTTASK()

/* WARNING: Control flow encountered bad instruction data */

void GETCURRENTTASK(void)

{
                    /* WARNING: Bad instruction - Truncating control flow here */
  halt_baddata();
}



// ---- Function: GETMODULEHANDLE @ 1018:0028 ----
// Signature: undefined GETMODULEHANDLE()

/* WARNING: Control flow encountered bad instruction data */

void GETMODULEHANDLE(void)

{
                    /* WARNING: Bad instruction - Truncating control flow here */
  halt_baddata();
}



// ---- Function: GETMODULEUSAGE @ 1018:002c ----
// Signature: undefined GETMODULEUSAGE()

/* WARNING: Control flow encountered bad instruction data */

void GETMODULEUSAGE(void)

{
                    /* WARNING: Bad instruction - Truncating control flow here */
  halt_baddata();
}



// ---- Function: GETMODULEFILENAME @ 1018:0030 ----
// Signature: undefined GETMODULEFILENAME()

/* WARNING: Control flow encountered bad instruction data */

void GETMODULEFILENAME(void)

{
                    /* WARNING: Bad instruction - Truncating control flow here */
  halt_baddata();
}



// ---- Function: GETPROCADDRESS @ 1018:0034 ----
// Signature: undefined GETPROCADDRESS()

/* WARNING: Control flow encountered bad instruction data */

void GETPROCADDRESS(void)

{
                    /* WARNING: Bad instruction - Truncating control flow here */
  halt_baddata();
}



// ---- Function: GETPRIVATEPROFILESTRING @ 1018:0038 ----
// Signature: undefined GETPRIVATEPROFILESTRING()

/* WARNING: Control flow encountered bad instruction data */

void GETPRIVATEPROFILESTRING(void)

{
                    /* WARNING: Bad instruction - Truncating control flow here */
  halt_baddata();
}



// ---- Function: WRITEPRIVATEPROFILESTRING @ 1018:003c ----
// Signature: undefined WRITEPRIVATEPROFILESTRING()

/* WARNING: Control flow encountered bad instruction data */

void WRITEPRIVATEPROFILESTRING(void)

{
                    /* WARNING: Bad instruction - Truncating control flow here */
  halt_baddata();
}



// ---- Function: GETDOSENVIRONMENT @ 1018:0040 ----
// Signature: undefined GETDOSENVIRONMENT()

/* WARNING: Control flow encountered bad instruction data */

void GETDOSENVIRONMENT(void)

{
                    /* WARNING: Bad instruction - Truncating control flow here */
  halt_baddata();
}



// ---- Function: GETWINFLAGS @ 1018:0044 ----
// Signature: undefined GETWINFLAGS()

/* WARNING: Control flow encountered bad instruction data */

void GETWINFLAGS(void)

{
                    /* WARNING: Bad instruction - Truncating control flow here */
  halt_baddata();
}



// ---- Function: MESSAGEBOX @ 1018:0048 ----
// Signature: undefined MESSAGEBOX()

/* WARNING: Control flow encountered bad instruction data */

void MESSAGEBOX(void)

{
                    /* WARNING: Bad instruction - Truncating control flow here */
  halt_baddata();
}



// ---- Function: ENUMTASKWINDOWS @ 1018:004c ----
// Signature: undefined ENUMTASKWINDOWS()

/* WARNING: Control flow encountered bad instruction data */

void ENUMTASKWINDOWS(void)

{
                    /* WARNING: Bad instruction - Truncating control flow here */
  halt_baddata();
}



// ---- Function: _WSPRINTF @ 1018:0050 ----
// Signature: undefined _WSPRINTF()

/* WARNING: Control flow encountered bad instruction data */

void _WSPRINTF(void)

{
                    /* WARNING: Bad instruction - Truncating control flow here */
  halt_baddata();
}



// TOTAL: 87 OK: 87 FAIL: 0
