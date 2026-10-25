/*------------------------------------------------------------------------
 * filename - suballoc.cpp  (rtlvar variant v2, G8-r2 2026-10-23)
 *
 * VARIANT LAW (ticket 001-r2-task-g8-fix2, measured twice: the 00:29 and
 * 01:37 boots both compiled this TU EMPTY - `#undef __DLL__` cannot clear
 * -WD's compiler-internal __DLL__ state, so the `#if !defined(__DLL__)`
 * guard always failed). Variant v2 drops the guard entirely: the kit's
 * link is not the vendor's DLL build, so the body is unconditional.
 * Byte-identical to the RTLSRC body otherwise. Publics/law: exactly
 * `_SubAllocClientData` 6-B _BSS + `___GetSubAllocClientData` code.
 *-----------------------------------------------------------------------*/

/*
 *      C/C++ Run Time Library - Version 8.0
 *
 *      Copyright (c) 1991, 1997 by Borland International
 *      All Rights Reserved.
 *
 */
/* $Revision:   8.2  $        */

struct far TSubAllocClientData
{
        void far *MemBlockPtr;
        int MemBlockCount;
};

extern "C"
{
        extern TSubAllocClientData far * far __GetSubAllocClientData();
}

TSubAllocClientData SubAllocClientData;

TSubAllocClientData far * far __GetSubAllocClientData()
{
    return &SubAllocClientData;
}
