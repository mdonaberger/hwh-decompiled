/* Function: FUN_1000_4ec2 at 1000:4ec2 */

undefined2 __cdecl16far FUN_1000_4ec2(void)

{
  undefined2 uVar1;
  int unaff_BP;
  undefined2 unaff_SS;
  int local_4;
  int iStack_2;
  
  iStack_2 = unaff_BP + 1;
  local_4 = 0;
  GETCURRENTTASK();
  ENUMTASKWINDOWS((char *)s_AppEventMessage_1150_11da + 6,&local_4,unaff_SS,0x4eab,0x1000);
  if (local_4 == 0) {
    uVar1 = 0x1000;
  }
  else {
    uVar1 = 0x2000;
  }
  return uVar1;
}


