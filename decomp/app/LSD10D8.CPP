/*
 * LSD10D8.CPP — HH16.EXE seg 28 (gid 0x10d8), the list-record family
 * Hollywood High (1996) by Theatrix Interactive
 *
 * Phase-3 draft — the list-record ctor @ 10d8:0000 (P3 census row
 * ?ListDtor, "twin content of FUN_10d8_0039 ListDtor").
 *
 *   span   [0x0000,0x0090) 144 B
 *   bytes  /tmp/hh16_10d8.bin (capstone CS_ARCH_X86 CS_MODE_16, base
 *          0x10d80000); offsets below are segment-relative
 *   census src2/target/p3-census-2026-10-20.md §10d8 row 0x0000
 *   twin   decomp/main16_raw.c:18057-18080 (FUN_10d8_02e2 ListCtor, the
 *          MAIN16 content-twin ctor at a DIFFERENT offset — alloc-if-null
 *          + init + bump the live count + return)
 *
 * FLAG (ctor-vs-dtor label): the census labels this row ?ListDtor (twin
 * content of the MAIN16 ListDtor, main16_raw.c:18032). The BYTES say it
 * is a CONSTRUCTOR:
 *   0x0011: 8b 46 06  cmp dword [bp+6], 0        node==NULL?
 *   0x0016: 75 14     jne 0x2c
 *   0x0018: 6a 23     push 0x23
 *   0x001a: 9a ff ff 00 00   lcall 0,0xffff      FarAlloc(0x23)
 *   0x001f: 83 c4 02  add sp, 2
 *   0x0022/25: save the result into the node param slots
 *   0x0028: 0b c2     or ax,dx
 *   0x002a: 74 54     je  0x80                    failed alloc -> done
 *   0x002c..: les bx,[bp+6]; init the record fields;
 *   0x0080: 66 36 ff 06 10 00  inc dword ss:[0x10]   bump the live count
 *   0x0086/89: reload the node; retf
 * i.e. alloc-if-NULL + field init + count-increment + return-node — the
 * ctor shape. The MAIN16 ListDtor (main16_raw.c:18032) is a real
 * destructor (dec count + tag + FarFree), and its HH16 content-twin is
 * ?Fn0090 @ 10d8:0090 (LSD0090.CPP, drafted with this family). Bytes
 * win: this row is the ctor. Named ListInit after the content, the
 * census ?ListDtor label kept in the crosswalk.
 *
 * Record: 0x23 (35) bytes; the field stores at 0x002f..0x0077 pin the
 * layout (store order, byte-cited):
 *   0x002f: mov word  es:[bx+2], 0        methodOff = 0
 *   0x0035: mov word  es:[bx],  0xde4     tag = 0x0de4 (fixup'd word)
 *   0x0040: mov word  es:[bx+0x1d], ax    arg2  -> +0x1d
 *   0x004b: mov dword es:[bx+0x1f], eax   arg3  -> +0x1f
 *   0x0053: mov dword es:[bx+4], 0xc      +4 = 0xc
 *   0x005f: mov dword es:[bx+8], 1        +8 = 1
 *   0x006b: mov dword es:[bx+0xd], 0      +0xd = 0
 *   0x0077: mov dword es:[bx+0x19], 0x80000000  +0x19 flag
 * (the 0x1e27 tag the MAIN16 ListDtor/ListCtor write is the module-
 * relative fixup word; HH16's stored form is 0x0de4 — same family tag,
 * twin-map fixup-masked.)
 *
 * The 0x000c lcall (xor ax,ax; lcall 0,0xffff) is the compiler-generated
 * __stkchk prologue thunk (the pilot's law), not authored.
 */

#include <stddef.h>
#include <dos.h>

typedef unsigned char  BYTE;
typedef unsigned short WORD;
typedef long           LONG;

/* The 0x23-byte list record — layout pinned by the ctor's store sequence
 * (LSD10D8.CPP header) and the sibling accessors (LSD00D9/LSD00FA/
 * LSD011A.CPP). */
typedef struct {
    WORD  tag;        /* +0x00 = 0x0de4 (HH16 stored form of the family tag) */
    WORD  methodOff;  /* +0x02 = 0 */
    LONG  f04;        /* +0x04 = 0xc */
    LONG  f08;        /* +0x08 = 1 */
    LONG  f0d;        /* +0x0d = 0 (the LSD00D9/LSD00FA accessor field) */
    WORD  _11[4];     /* +0x11..+0x18 (4 words, unwritten by the ctor) */
    LONG  flag19;     /* +0x19 = 0x80000000 */
    WORD  f1d;        /* +0x1d = arg2 */
    LONG  f1f;        /* +0x1f = arg3 */
} LISTREC;            /* 0x23 */
typedef LISTREC far *LISTNODE;

#define LIST_REC_TAG  0x0de4
#define LIST_REC_SIZE 0x23   /* app-window2 2026-10-20: first-compile fix
                                (undefined at the FarAlloc site) */

/* cross-module surface (FUN_ ids are the permanent crosswalk) */
extern void far * far FarAlloc(WORD cb);   /* FUN_1000_402a */

/* ListInit @ 10d8:0000 (census ?ListDtor; content-twin of the MAIN16
 * ListCtor, FUN_10d8_02e2) — alloc-if-NULL, init the record, bump the
 * module live-object count at DGROUP:0x10, return the record. The dtor
 * twin is ?Fn0090 @ 10d8:0090 (LSD0090.CPP). */
LISTNODE far ListInit(LISTNODE node, WORD f1d, LONG f1f)
{
    if (node == NULL) {
        if ((node = (LISTNODE)FarAlloc(LIST_REC_SIZE)) == NULL)
            goto done;
    }
    node->methodOff = 0;
    node->tag       = LIST_REC_TAG;
    node->f1d       = f1d;
    node->f1f       = f1f;
    node->f04       = 0xc;
    node->f08       = 1;
    node->f0d       = 0;
    node->flag19    = 0x80000000;
done:
    (*(long near *)0x10) += 1;             /* the module live-object count
                                              at DGROUP:0x10 — near-cast,
                                              ss-relative (the target
                                              stores it ss:-prefixed) */
    return node;
}
