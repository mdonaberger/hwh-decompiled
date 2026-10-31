/*
 * IC0342.CPP - MAIN16.DLL gid 0x1100 ord 33 @ 0x0342 - the DynArray
 * op-forwarder family (fns 8-15; fn8/9 are 41-B TWINs of the
 * ord28@0x00dd/ord38 accessor law, fn10/11 the Remove pair)
 * Hollywood High (1996) by Theatrix Interactive
 *
 * P1 roll 5 (2026-10-21). Byte evidence: /tmp/p1r5/main16_ord33.bin,
 * base 0x11000000.
 *
 * fn08 [0x0342,0x036b) 41 B - DAOp8(this,a,b): push 4 -> lcall
 *   seg5:0x841 (add sp,8) 0x0353..0x0364. TWIN ord28@0x00dd family.
 * fn09 [0x036b,0x0394) 41 B - DAOp9(this,a,b): lcall seg5:0x90e
 *   0x037c..0x038d. TWIN same family.
 * fn10 [0x0394,0x03ba) 38 B - DAPop(this): push 0, this -> lcall
 *   seg5:0xaa1 (Remove) (add sp,8) 0x03a5..0x03b3. TWIN
 *   ord28@0x0538 == ord38@0x03e8.
 * fn11 [0x03ba,0x03e9) 47 B - DAPopLast(this): Remove(seg5:0xaa1)
 *   (this, count-1) 0x03cb..0x03e2 (the 66 dec form). TWIN
 *   ord28@0x03e8 == ord38@0x040e.
 * fn12 [0x03e9,0x0412) 41 B - DAOp12(this,a,b): lcall seg5:0xc72
 *   0x03fa..0x040b. TWIN family.
 * fn13 [0x0412,0x043f) 45 B - DAIns13(this,a,b,LONG c): push 5 words
 *   (3 far args) -> lcall seg5:0xcd2 (add sp,0xc) 0x0423..0x0438.
 *   TWIN ord28@0x02b5 == ord38@0x02b5.
 * fn14 [0x043f,0x0468) 41 B - DAOp14(this,a,b): lcall seg5:0xd30
 *   0x0450..0x0461. TWIN family.
 * fn15 [0x0468,0x049d) 53 B - DAFind15(this, key LONG): r = key
 *   [bp-6] -> lcall seg5:0xb5b (add sp,8) 0x0482..0x0493; return
 *   dx:ax. TWIN ord28@0x0496 == ord38@0x04bc.
 * ALL NON-EH.
 */

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef unsigned long  LONG;

extern LONG far DAOp5(void far *lst, void far *key);
                             /* seg5:0x0b5b */
extern void far DAOpA5(void far *lst, void far *key);
                             /* seg5:0x0841 */
extern void far DAOpB5(void far *lst, void far *key);
                             /* seg5:0x090e */
extern void far DAOpC5(void far *lst, void far *key);
                             /* seg5:0x0c72 */
extern void far DAOpD5(void far *lst, void far *key);
                             /* seg5:0x0d30 */
extern void far DARemove5(void far *lst, LONG idx);
                             /* seg5:0x0aa1 */
extern void far DAIns5(void far *lst, void far *a, void far *b,
                       LONG c);
                             /* seg5:0x0cd2 (add sp,0xc) */

void far DAOp8(void far *lst, void far *a, void far *b)
{
    DAOpA5(lst, a);                     /* 0x0353 */
    (void)b;
}

void far DAOp9(void far *lst, void far *a, void far *b)
{
    DAOpB5(lst, a);                     /* 0x037c */
    (void)b;
}

void far DAPop(void far *lst)
{
    DARemove5(lst, 0L);                 /* 0x03a5 */
}

void far DAPopLast(void far *lst)
{
    DARemove5(lst,
        *(LONG far *)((char far *)lst + 4) - 1);  /* 0x03cb */
}

void far DAOp12(void far *lst, void far *a, void far *b)
{
    DAOpC5(lst, a);                     /* 0x03fa */
    (void)b;
}

void far DAIns13(void far *lst, void far *a, void far *b, LONG c)
{
    DAIns5(lst, a, b, c);               /* 0x0423 */
}

void far DAOp14(void far *lst, void far *a, void far *b)
{
    DAOpD5(lst, a);                     /* 0x0450 */
    (void)b;
}

LONG far DAFind15(void far *lst, LONG key)
{
    return DAOp5(lst, (void far *)&key);          /* 0x0482 */
}
