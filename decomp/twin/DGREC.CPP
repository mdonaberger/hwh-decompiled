/* DGREC.CPP — ord-43 block 9: the five 20-B link-resolved record tables
   (SHARED — byte-equal modulo the pointer words across HH16/UNLOCK; one
   source links both twins). Measured from HH16.EXE 0x41C2 / UNLOCK.EXE 0x39D4.
   LAW (dgroup-s1-2026-10-21.md §2): the self pointers are NEAR-QUALIFIED
   initializers — BCC emits offset-only FIXUPP and TLINK resolves them
   statically to real bytes (probe PROB1.EXE words 0xC2/0xC4 = 0x76/0x8F);
   they must NOT become far pointers, or they render ff ff/00 00 and add five
   stype-3 records — the MD5 dies. Struct is byte-packed (-a-), 20 B. */

struct DgRec9 {
    int w0;              /* 0x0000 */
    int id;              /* 0x0209 0x020A 0x0202 0x0243 0x0242 */
    int seq;             /* 0..4 */
    char pad[12];        /* zeros */
    char near *self;     /* -> own record start (link-resolved) */
};

static struct DgRec9 dgRecTbl[5] = {
    {0, 0x0209, 0, {0}, (char near *)(dgRecTbl + 0)},
    {0, 0x020A, 1, {0}, (char near *)(dgRecTbl + 1)},
    {0, 0x0202, 2, {0}, (char near *)(dgRecTbl + 2)},
    {0, 0x0243, 3, {0}, (char near *)(dgRecTbl + 3)},
    {0, 0x0242, 4, {0}, (char near *)(dgRecTbl + 4)},
};
/* The self links are address constants of statics: BCC emits offset-only
   FIXUPP and TLINK resolves them statically to the record starts (the
   dgroup-s1 §2.2 law; DGPROBE P-A census class). If BCC 4.52 rejects the
   in-own-initializer reference, fall back to 0 here — but then the words
   render 0x0000 (DGPROBE's gRec precedent), NOT the target's self offsets,
   so the correct spelling must be pinned at the first compile. */
