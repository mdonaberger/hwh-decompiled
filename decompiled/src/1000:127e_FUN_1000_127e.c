/* Function: FUN_1000_127e at 1000:127e */

char * __cdecl16far FUN_1000_127e(int param_1,undefined2 param_2,char param_3)

{
  char *pcVar1;
  int iVar2;
  undefined4 local_6;
  
  iVar2 = FUN_1000_15dc(param_1,param_2);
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


