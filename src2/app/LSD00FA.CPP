/*
 * LSD00FA.CPP — HH16.EXE seg 28 (gid 0x10d8), the list-record family
 * Hollywood High (1996) by Theatrix Interactive
 *
 * Phase-3 draft — the +0x0d far-pair getter @ 10d8:00fa (P3 census row
 * ?Fn00fa).
 *
 *   span   [0x00fa,0x011a) 32 B
 *   bytes  /tmp/hh16_10d8.bin (capstone CS_ARCH_X86 CS_MODE_16, base
 *          0x10d80000)
 *   census src2/target/p3-census-2026-10-20.md §10d8 row 0x00fa
 *
 *   0x010b: les bx,[bp+6]
 *   0x010e: mov dx, es:[bx+0xf]     segment half
 *   0x0112: mov ax, es:[bx+0xd]     offset half
 * i.e. return the FAR POINTER stored at the record's +0x0d (offset) /
 * +0x0f (segment) — the off/seg pair whose offset half LSD00D9.CPP
 * writes. The 0x0106 lcall is the compiler __stkchk thunk.
 *
 * The +0x0d..+0x10 field is thus a far pointer (off+seg), not a bare
 * LONG: the ctor zeroes it (LSD10D8.CPP), LSD00D9 writes its offset
 * half (the bytes there are a 32-bit store of the value in eax — which
 * covers +0x0d..+0x10; a caller passing a far pointer as two words
 * matches, and the getter here reads the pair), and this row reads it
 * back as a far pair.
 */

#include <stddef.h>
#include <dos.h>

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef long           LONG;

/* The 0x23-byte list record (see LSD10D8.CPP for the full layout). */
typedef struct {
    WORD  tag;
    WORD  methodOff;
    LONG  f04;
    LONG  f08;
    WORD  f0d_off;    /* +0x0d offset half of the +0x0d far pair */
    BYTE  _11[0x13];  /* +0x11..+0x22 (pad to the 0x23 record end) */
} LISTREC;            /* 0x23 */
typedef LISTREC far *LISTNODE;

/* Fn00fa @ 10d8:00fa (census ?Fn00fa) — read the +0x0d far pair back as
 * a far pointer. (app-window2 2026-10-20 first-compile fix: the
 * `*(void far * far)` spell is "Not an allowed type" in BCC 4.52 —
 * read through a SIZED `long far *`, then cast.) */
void far * far ListGetField0d(LISTNODE node)
{
    return (void far *)*(long far *)&node->f0d_off;
}
