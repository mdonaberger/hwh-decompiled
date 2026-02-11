/* Function: FUN_1128_07be at 1128:07be */

void __cdecl16far FUN_1128_07be(undefined2 param_1,int param_2,undefined4 param_3)

{
  undefined2 unaff_SS;
  undefined2 local_1e;
  undefined4 local_1c;
  undefined2 local_18;
  undefined2 local_16;
  undefined2 local_14;
  char *local_12;
  char *local_10;
  
  FUN_1000_41cb();
  *(undefined2 *)0x3c1c = param_1;
  if (param_2 == 0) {
    local_1e = 0x2b;
    local_1c = param_3;
    local_18 = 0;
    local_16 = 4;
    local_14 = param_1;
    local_10 = (char *)0x802;
    LOADICON();
    local_10 = (char *)s_AppEventMessage_1150_11da + 6;
    local_12 = (char *)0x812;
    LOADCURSOR();
    local_10 = (char *)0x81c;
    GETSTOCKOBJECT();
    local_10 = (char *)&local_1e;
    local_12 = (char *)s_AppEventMessage_1150_11da + 6;
    local_14 = 0x839;
    REGISTERCLASS();
  }
  return;
}


