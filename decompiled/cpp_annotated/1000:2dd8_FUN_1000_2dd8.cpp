//
// ========================================================================
// Hollywood High (1996) - Decompiled and Annotated
// ========================================================================
//
// File: 1000:2dd8_FUN_1000_2dd8.c
// Function: 1000:2dd8_FUN_1000_2dd8
// Address: 1000:2dd8
// Segment: 1000 - Main code segment - Core application logic
//
// Description:
//   Linked list traversal - Recursive list traversal function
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

/* Function: FUN_1000_2dd8 at 1000:2dd8 */

uint __cdecl16far  // Far call - cross-segment (16-bit) FUN_1000_2dd8(byte param_1,int *param_2)

{
  byte *pbVar1;
  int iVar2;
  undefined2 uVar3;
  
  DAT_1150_8e2a = param_1;
  // Data reference: segment 1150 (Data segment - Global data and strings)
  uVar3 = (undefined2)((ulong)param_2 >> 0x10);
  if (*param_2 < -1) {
    *param_2 = *param_2 + 1;
    iVar2 = ((int *)param_2)[7];
    pbVar1 = (byte *)((int *)param_2)[6];
    ((int *)param_2)[6] = ((int *)param_2)[6] + 1;
    *pbVar1 = DAT_1150_8e2a;
    // Data reference: segment 1150 (Data segment - Global data and strings)
    if (((*(byte *)((int *)param_2 + 1) & 8) == 0) ||
       ((DAT_1150_8e2a != 10 && (DAT_1150_8e2a != 0xd)))) goto LAB_1000_2f5f;
       // Data reference: segment 1150 (Data segment - Global data and strings)
    iVar2 = FUN_1000_292c((int *)param_2,uVar3);
  }
  else {
    if (((*(byte *)((int *)param_2 + 1) & 0x90) != 0) || ((*(byte *)((int *)param_2 + 1) & 2) == 0))
    {
      ((int *)param_2)[1] = ((int *)param_2)[1] | 0x10;
      return 0xffff;
    }
    ((int *)param_2)[1] = ((int *)param_2)[1] | 0x100;
    if (((int *)param_2)[3] == 0) {
      if ((*(byte *)((char)((int *)param_2)[2] * 2 + 0x45ad) & 8) != 0) {
        FUN_1000_1f04((int)(char)((int *)param_2)[2],0,0,2);
      }
      if (((((DAT_1150_8e2a == 10) && ((*(byte *)((int *)param_2 + 1) & 0x40) == 0)) &&
      // Data reference: segment 1150 (Data segment - Global data and strings)
           (iVar2 = FUN_1000_3808((int)(char)((int *)param_2)[2],0x4a28,
                                  (char *)s_AnimateIdle_____a_>things__1150_114b + 5,1), iVar2 != 1)
           ) || (iVar2 = FUN_1000_3808((int)(char)((int *)param_2)[2],(undefined1 *)&DAT_1150_8e2a,
           // Data reference: segment 1150 (Data segment - Global data and strings)
                                       (char *)s_AnimateIdle_____a_>things__1150_114b + 5,1),
                iVar2 != 1)) && ((*(byte *)((int)(int *)param_2 + 3) & 2) == 0)) {
        ((int *)param_2)[1] = ((int *)param_2)[1] | 0x10;
        return 0xffff;
      }
      goto LAB_1000_2f5f;
    }
    if ((*param_2 != 0) && (iVar2 = FUN_1000_292c((int *)param_2,uVar3), iVar2 != 0)) {
      return 0xffff;
    }
    *param_2 = -((int *)param_2)[3];
    iVar2 = ((int *)param_2)[7];
    pbVar1 = (byte *)((int *)param_2)[6];
    ((int *)param_2)[6] = ((int *)param_2)[6] + 1;
    *pbVar1 = DAT_1150_8e2a;
    // Data reference: segment 1150 (Data segment - Global data and strings)
    if (((*(byte *)((int *)param_2 + 1) & 8) == 0) ||
       ((DAT_1150_8e2a != 10 && (DAT_1150_8e2a != 0xd)))) goto LAB_1000_2f5f;
       // Data reference: segment 1150 (Data segment - Global data and strings)
    iVar2 = FUN_1000_292c((int *)param_2,uVar3);
  }
  if (iVar2 != 0) {
    return 0xffff;
  }
LAB_1000_2f5f:
  return (uint)DAT_1150_8e2a;
  // Data reference: segment 1150 (Data segment - Global data and strings)
}



