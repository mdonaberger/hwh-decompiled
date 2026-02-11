/* Function: FUN_1128_0a58 at 1128:0a58 */

void __cdecl16far
FUN_1128_0a58(undefined2 *param_1,undefined4 param_2,char param_3,int param_4,int param_5)

{
  ulong uVar1;
  undefined2 *puVar2;
  int unaff_SI;
  undefined2 uVar3;
  int unaff_SS;
  int local_c;
  int *local_a;
  
  FUN_1000_41cb();
  uVar3 = (undefined2)((ulong)param_1 >> 0x10);
  puVar2 = (undefined2 *)param_1;
  *(undefined4 *)(puVar2 + 4) = 0xc40000;
  *(ulong *)(puVar2 + 4) = *(ulong *)(puVar2 + 4) | 0x2000000;
  if (param_5 != 0) {
    *(ulong *)(puVar2 + 4) = *(ulong *)(puVar2 + 4) | 0x80000;
  }
  if (param_3 != '\0') {
    *(ulong *)(puVar2 + 4) = *(ulong *)(puVar2 + 4) | 0x10000000;
  }
  switch(param_4) {
  case 0:
    break;
  case 1:
  case 2:
  case 3:
    if (param_4 == 2) {
      uVar1 = 0x800000;
    }
    else {
      uVar1 = 0x400000;
    }
    *(ulong *)(puVar2 + 4) = *(ulong *)(puVar2 + 4) | uVar1;
    *(ulong *)(puVar2 + 4) = *(ulong *)(puVar2 + 4) | 0x80000000;
    *(ulong *)(puVar2 + 4) = *(ulong *)(puVar2 + 4) & 0xff33ffff;
    break;
  default:
    *(ulong *)(puVar2 + 4) = *(ulong *)(puVar2 + 4) & 0xfffbffff;
    break;
  case 5:
    *(ulong *)(puVar2 + 4) = *(ulong *)(puVar2 + 4) | 0x400000;
    *(ulong *)(puVar2 + 4) = *(ulong *)(puVar2 + 4) & 0xfffbffff;
    break;
  case 8:
    *(ulong *)(puVar2 + 4) = *(ulong *)(puVar2 + 4) | 0x30000;
    break;
  case 0xc:
    *(ulong *)(puVar2 + 4) = *(ulong *)(puVar2 + 4) | 0x30000;
    *(ulong *)(puVar2 + 4) = *(ulong *)(puVar2 + 4) & 0xfffbffff;
  }
  if ((*(ulong *)(puVar2 + 4) & 0x10000) != 0) {
    *(ulong *)(puVar2 + 4) = *(ulong *)(puVar2 + 4) | 0x40000;
  }
  local_c = (int)((ulong)param_2 >> 0x10);
  if (*(int *)((int)param_2 + 6) - *(int *)((int)param_2 + 2) < 0x3c) {
    *(ulong *)(puVar2 + 4) = *(ulong *)(puVar2 + 4) & 0xfff4ffff;
  }
  local_a = &local_c;
  FUN_1000_480f();
  local_a = &local_c;
  local_c = 0;
  FUN_1128_0841(*(undefined4 *)(puVar2 + 4));
  *param_1 = local_a;
  puVar2[1] = local_c;
  puVar2[2] = unaff_SI - (int)local_a;
  puVar2[3] = unaff_SS - local_c;
  return;
}


