/*
 * LSD00D9.CPP — HH16.EXE seg 28 (gid 0x10d8), the list-record family
 * Hollywood High (1996) by Theatrix Interactive
 *
 * Phase-3 draft — the +0x0d LONG setter @ 10d8:00d9 (P3 census row ?Fn00d9).
 *
 *   span   [0x00d9,0x00fa) 33 B
 *   bytes  /tmp/hh16_10d8.bin (capstone CS_ARCH_X86 CS_MODE_16, base
 *          0x10d80000)
 *   census src2/target/p3-census-2026-10-20.md §10d8 row 0x00d9
 *
 *   0x00ea: 8e 06 ...  les bx,[bp+6]
 *   0x00ed: 8b 46 0a 0c? — mov eax, dword [bp+0xa]  (arg2, a LONG)
 *   0x00f1: mov dword es:[bx+0xd], eax
 * i.e. store the incoming LONG into the record's +0x0d field — the same
 * field the ctor (LSD10D8.CPP) zeroes. One-arg node + one LONG value.
 * The 0x00e5 lcall is the compiler __stkchk thunk.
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
    LONG  f0d;        /* +0x0d — the field this setter writes */
    BYTE  _11[0x12];
} LISTREC;            /* 0x23 */
typedef LISTREC far *LISTNODE;

/* Fn00d9 @ 10d8:00d9 (census ?Fn00d9) — set the +0x0d LONG field. */
void far ListSetField0d(LISTNODE node, LONG v)
{
    node->f0d = v;
}
