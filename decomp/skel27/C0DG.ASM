;[]------------------------------------------------------------[]
; MINTS 092-mintall16 (fn=1; the 114-name carrier-vacate mint, iso-true):
;   @Op1_0113$qnv@0x113 (iso-true 0001:0113; __GetDGROUP entry; hand-
;    proven byte map 0xc5..0x118, the @Op<seg>_<hex> name self-pins; gate =
;    boot-#19 MAP re-grep 0001:0113 + TLINK undefined={} )
;|      C0D.ASM -- Start Up Code For Windows DLLs               |
;[]------------------------------------------------------------[]

;
;       C/C++ Run Time Library - Version 8.0
; 
;       Copyright (c) 1991, 1997 by Borland International
;       All Rights Reserved.
; 
; $Revision:   8.2  $

                locals

                __C0__ = 1
include         RULES.ASI

                ASSUME CS:_TEXT, DS:DGROUP

                public  __acrtused              ;satisfy MS for now
__acrtused      equ     0


                extrn LIBMAIN:far       ;the C routine to be called
                extrn LOCALINIT:far     ;Windows heap init routine
                extrn LOCKSEGMENT:far
                extrn UNLOCKSEGMENT:far
                extrn GETWINFLAGS:far
                extrn __WEP:far
                extrn __cexit:DIST
ifdef	__LARGE__
ifndef	_BUILDRTLDLL
                extrn GETMODULEHANDLE:far
                extrn GETPROCADDRESS:far
; 002-r2 (2026-10-23): `extrn __LOCKDLL:DIST` DELETED - the symbol
; debt-converts (no resolver: CRTLDLL dropped; ABS0 AT-seg fataled
; TLINK; the target slot needs no fixup - see the DB law at :234).
else
		extrn ___cg_init:DIST
		extrn ___cg_exit:DIST
		extrn __CG_QUIET:DIST
endif
endif
; G8-r2 law (2026-10-23, measured): the stock `extrn __setupio:near`
; lib-pull line is DELETED. The r1 /ml flip made it live-mixed and it
; pulled CWL setupio.c (+6 INITDATA: its near-02 self-registration) and
; setvbuf.c (+4 zero _DATA); the target carries neither (14 SE entries,
; _DATA ends 0x4eb4).

                public LibEntry         ;Entry point for the DLL
                publicdll WEP

NULL            segment
                db      16 dup (0)              ;Windows
                db       4 dup (0)              ;destructor count
                db       2 dup (0)              ;exception list
                db       4 dup (0)              ;exception vptr
                db       6 dup (0)              ;reserved
                db       2 dup (0)              ;VBX control jump vector
                                                ;MUST be at SS:20h
                db       2 dup (0)              ;reserved
                ends

_CVTSEG         segment
                public __RealCvtVector
__RealCvtVector label word
                ends

_SCNSEG         segment
                public __ScanTodVector
__ScanTodVector label word
                ends

_FPSEG          segment
                public __FPVector
; G8 law (2026-10-23, measured): the target's FPSEG at [0x4eb4,0x4eb8) is
; `26 16 00 00` - TLINK places _FPSEG right after the _DATA chain ends, so
; the value must be 0x1626, not the placeholder 0.
__FPVector      dd      001626h
                ends

_DATA           segment
                public _errno
_errno          dw      0
                public __protected
__protected     dw      0
                public __8086
__8086          dw      0
                public __8087
__8087          dw      0
                public __version
__version       label word
                public __osversion
__osversion     label word
                public __osmajor
__osmajor       db      0
                public __osminor
__osminor       db      0
                public __osmode         ;Used for OS/2 protected mode by MS,
__osmode        db      0               ;currently set to 0 under Windows
                public __hInstance
__hInstance     dw      0
                public __WinAllocFlag   ;Used by malloc for additional flags
__WinAllocFlag  dw      2000h           ;to pass to GlobalAlloc (used in DLLs)
                                        ;default value is GMEM_SHARE
                public __LockWIN87EM    ;Used do lock down WIN87EM to avoid
__LockWIN87EM   dw      1               ;DLL unload ordering problem

ifdef	__LARGE__
ifndef	_BUILDRTLDLL
                public __LockRTLHandle
__LockRTLHandle dw      0               ;Handle of RTLDLL (locked)
FREELIBRARYPROC	dd	0		;True address of FreeLibrary
KERNELSTRING	db	"KERNEL", 0	;Name of KERNEL.EXE
FREELIBRARYSTRING db	"FREELIBRARY", 0;Name of FreeLibrary procedure
endif
endif

	        public  __abend
__abend		label   word
_abend          dw      1               ;If LibEntry is called gets set to
                                        ;normal state (0).  If it is 1 then
                                        ;exit routines are not performed
                                        ;Gets set to 1 if DLL is terminated
                                        ;by a call to abort() or _exit().

CopyRight       db      'Borland C++ - Copyright 1995 Borland Intl.',0
                ends

; 029-corridor-fix (2026-10-23, org 20261023-2124): BYTE, not the TASM
; WORD default. The _TEXT PHYSICAL takes its alignment from the FIRST
; contributor - C0D - and TLINK pads a WORD-physical's close to even:
; the session-28 vacate let _TEXT close ODD for the first time (chain
; ends 24,581 = 0x6005) and the 21:22 boot rendered 24,582 with ONE
; trailing 00 at 0x6005 (the pad). The vendor's _TEXT closes odd, so
; the physical must be BYTE. Internal per-contribution pads are
; per-segdef (boot-proven: every band/corridor landing is
; target-exact); only the end pad disappears.
; 001-flags-seams CORRECTION (2026-10-23, org 20261023-2235,
; tool-measured): the physical-close theory above is REFUTED - the
; 22:33 boot still rendered 24,582 with the bare (TASM-default WORD)
; _TEXT, and the target itself CARRIES C0D's word-align zero at 411
; (our seg-1 is byte-equal through 0x6004), so the physical stays
; WORD and closes nothing. THE MEASURED LAW: TLINK pads a
; contribution's END to even when that contribution's own SEGDEF is
; WORD+ and its placed end is odd; BYTE-declared contributions never
; pad (seg-2 proof: seven +1s exactly at the odd-placement-ends of
; the WORD-declared S2* cells; seg-1 proof: the WORD cells here end
; even and never pad). The ord-1 +1 is therefore S1TIMEB's pad -
; _TEXT SEGMENT WORD PUBLIC 'CODE' over [0x54f0,0x6005) ending 24,581
; ODD - and the fix is S1TIMEB -> BYTE (CEO routing; not this file).
; This bare `_TEXT segment` STAYS: C0D ends 412 (even) and the
; zero at 411 is target-true.
_TEXT           segment
; MINTS T9 (boot-33 tranche, lane Tq9): @Op1_0000$qnv
; (zero image bytes; the 092 in-segment PUBLIC pattern - the
;  proven @Op1_0113 form in this file).
                PUBLIC  @Op1_0000$qnv
@Op1_0000$qnv   LABEL   BYTE

LibEntry        proc far
                mov     __hInstance, di ;save SI and DI
                push    si

                push    di              ;handle of the module instance
                push    ds              ;library data segment
                push    cx              ;heap size
                push    es              ;command line segment
                push    si              ;command line offset

                ;if we have some heap then initialize it
                jcxz    @@Init          ;jump if no heap specified

                ;call the Windows function LocalInit() to set up the heap
                ;LocalInit(uint segment, uint startOffset, uint endOffset)

                push    ds              ;Heap segment
                xor     ax,ax
                push    ax              ;Heap start offset in segment
                push    cx              ;Heap end offset in segment
                call    LOCALINIT
                xchg    ax,cx
                jcxz    @@JmpExit       ;quit if it failed
                jmp     short @@Init
@@JmpExit:      jmp     @@Exit

@@Init:

IF LDATA EQ false
                mov     ax,-1
                push    ax
                call    LOCKSEGMENT
ENDIF

                ;Clear _BSS, uninitialized data area

                xor     ax, ax
                push    ds
                pop     es
                mov     di,offset DGROUP:BeginBSS
                mov     cx,offset DGROUP:EndBSS
                sub     cx,di
                cld
                rep
                stosb

;Determine DOS version

                mov     ah, 30h
                int     21h
                mov     __version, ax   ; save minor and major revision

;Determine whether we are in protected mode

                call    GETWINFLAGS
                test    ax,1            ; WF_PMODE = 1
                jz      @@realmode      ; Note:  GETWINFLAGS returns a long,
                                        ; so if WF_PMODE changed it could be
                                        ; in the high word.
                mov     __protected, 8  ; Eight is for convenience.
@@realmode:

;Test for 8087 presence

                test    ax,0400h        ; WF_8087 = 0x0400
                jz      @@no8087
                mov     __8087, 1
@@no8087:
                and     ax,08h+04h+02h  ; WF_CPU486|WF_CPU386|WF_CPU286
                shr     ax,1            ; Convert to 4 or 2 or 1 or 0
                test    ax,0004h        ; Have 4, 486 done
                jnz     @@NoAdjust
                or      ax,ax           ; Have 0, 8086 done
                jz      @@NoAdjust
                inc     ax              ; Have 2 or 1, need 3 or 2
@@NoAdjust:
                mov     __8086,ax       ; Set CPU Type

ifdef	_BUILDRTLDLL
;Init CG
		call	___cg_init
		test	ax,ax
		jnz	@@Exit
endif
		
;Call our initialization functions, including C++ static constructors.

                mov     ax,ds
                mov     es,ax
; 001 lane-1 (2026-10-23, org 20261023-1136): the target bakes DGROUP
; 0x4eb2/0x4ee8 here - the shipped init SE span [0x4eb2,0x4ee8), 9
; records (DGROUP bytes raw-0-equal across [0x4eb2,0x4f0c); the SE
; far entries ride seg57 st3 records, near entries are raw-baked). The
; scaffold's InitStart/InitEnd symbols sit at 0x4eb8/0x4f00 (the stub
; span). 001-s1-fpconv FLIP (2026-10-23, org 20261023-1236): LANDED -
; the wild-call hazard is retired at this session's cutover (EXT27
; retires; lane 6's S1STR2 carries the seg1:0x1626 real body), so the
; DB-verbatim rows replace the symbolic pair (the boot-green 5-B-debt
; state ends; image-exact bake):
                DB      0BEh,0B2h,04Eh                  ;mov si,->0x4eb2
                DB      0BFh,0E8h,04Eh                  ;mov di,->0x4ee8

                call    Initialize
                mov     _abend, 0                       ; Set LibEntry called

                ;invoke the C routine to do any special initialization
@@Main:         call    LIBMAIN         ;invoke the 'C' routine (result in AX)
                ; 001 lane-1 debt law (2026-10-23): the target bakes the
                ; far-call placeholder 9a ff ff 00 00 here + an st3
                ; internal record -> (2,0x1daa) (LibEntry's LIBMAIN). This
                ; call is LIVE at every boot - a literal placeholder would
                ; far-call 0000:FFFF - so the real `call LIBMAIN` stays;
                ; TLINK resolves it near against the scaffold stub
                ; (90 0e e8 rel16, no record - the L8 rewrite class) and
                ; the 5-B image diff self-heals when seg 2 lands with the
                ; LIBMAIN provider at 0x1daa. Filed lane-coordination debt,
                ; NOT a G2 record debt.
                or  ax, ax

ifdef	__LARGE__
ifndef	_BUILDRTLDLL
                jz  @@LibMainRet

                push    ax
                DB      090h, 00Eh, 0E8h, 0D5h, 04Fh
                ; 002-r2 law: iso MAIN16 seg1 rel 0x7e-0x82 = the
                ; RESOLVED dual-flavor lock call (nop/push cs/call
                ; +0x4FD5 -> lock routine at seg1 rel 0x5058; NO
                ; fixup record at the slot). DB-verbatim - identical
                ; 5 B to the emitted `call __LOCKDLL` far slot.
                mov 	__LockRTLHandle, ax
                push	ds
		mov	ax, OFFSET KERNELSTRING
		push	ax
                call	GETMODULEHANDLE
                push	ax
                push	ds
		mov 	ax, OFFSET FREELIBRARYSTRING
                push	ax
                call	GETPROCADDRESS
                mov	word ptr [FREELIBRARYPROC + 0], ax
                mov	word ptr [FREELIBRARYPROC + 2], dx
                pop ax
@@LibMainRet:
endif
endif
                mov     di, __hInstance ;restore SI and DI
                pop     si
                ret

@@Exit:         mov ax, 0               ;set return code
                pop si                  ;remove arguments to LIBMAIN
                pop es                  ;  since we didn't call it.
                pop cx
                pop ds
                pop di
                pop si                  ;restore saved SI.  DI is restored
                ret                     ;  by removing arguments to LIBMAIN
                endp

;---------------------------------------------------------------------------
;       _cleanup()      call all #pragma exit cleanup routines.
;       _checknull()    check for null pointer zapping copyright message
;       _terminate(exitcode, quick)     exit program with error code
;       _restorezero()  restore interrupt vectors
;
;       These functions are called by exit(), _exit(), _cexit(),
;       and _c_exit().
;---------------------------------------------------------------------------

;       Call cleanup routines

__cleanup       PROC    DIST
                PUBLIC  __cleanup

                mov     ax,ds
                mov     es,ax
                push    si
                push    di
; 001 lane-1 (2026-10-23): ExitStart DB-verbatim = the target bake
; 0x4ee8 (exit SE span [0x4ee8,0x4f0c), 6 records; ExitEnd symbolic
; already emits 0x4f0c both sides). BOOT-SAFE NOW: every callee in the
; flipped span is already executed by today's init walk (0x16c4,
; 0x3685, 0x3843, 0x4000 - the cand seg57 records bind them to
; boot-proven stubs); the flip only moves them from the init walk to
; the exit walk (the shipped grouping). The far entries ride seg57
; st3 records; near entries are raw-baked offsets.
                DB      0BEh,0E8h,04Eh                  ;mov si,->0x4ee8 (was offset DGROUP:ExitStart)
                mov     di,offset DGROUP:ExitEnd
                call    Cleanup
                pop     di
                pop     si
                ret
__cleanup       ENDP

;       Check for null pointers before exit.  NO-OP on Windows.

__checknull     PROC    DIST
                PUBLIC  __checknull
                ret
__checknull     ENDP

;       Restore grabbed interrupt vectors.  NO-OP on Windows.

__restorezero     PROC    DIST
                PUBLIC  __restorezero
                ret
__restorezero     ENDP

;       Exit to DOS
;
; Usage:        void _terminate(int exitcode, int quick);

__terminate     PROC    DIST
                PUBLIC  __terminate

                mov     bp,sp
                mov     al,[bp+cPtrSize]        ; get exitcode
                mov     ah,4ch
                int     21h
                ret
                endp

WEP             proc    windows pascal far nParam:WORD
                push    si
                push    di

                cmp     _abend, 0
                jne     @@error

ifdef	_BUILDRTLDLL
;Tell CG not to display message box
		call	__CG_QUIET
endif

                push    nParam
                call    __WEP
                ; 001 lane-1 debt law (2026-10-23): the target bakes
                ; 9a ff ff 00 00 + st3 internal -> (2,0x1dd1) here (WEP's
                ; __WEP call). Same live-path class as the @@Main LIBMAIN
                ; debt: real call kept (boot-safe near resolution against
                ; the scaffold stub), self-heals when seg 2 lands.
                ; The `call __cexit` two rows down carries the same class
                ; as a 2-B rel16 operand debt: the target resolved it near
                ; to seg1 0x579a (90 0e e8 a8 48); ours resolves near to
                ; the stub provider (90 0e e8 46 1a today) and self-heals
                ; when the exit-signal lane lands the real __cexit body.
                push    ax
                call    __cexit         ; perform cleanup without exiting

@@unlock:

ifdef	__LARGE__
ifndef	_BUILDRTLDLL
		mov	ax, __LockRTLHandle
		or	ax, ax
		jz	@@RTLNotLocked
		push	ax
		call	dword ptr [FREELIBRARYPROC]
@@RTLNotLocked:
endif
endif

ifdef	_BUILDRTLDLL
;Init CG
		call	___cg_exit
endif

IF LDATA EQ false
                mov     ax,-1
                push    ax
                call    UNLOCKSEGMENT
ENDIF

                pop     ax
                pop     di
                pop     si
                ret

@@error:
                push    1
                jmp     @@unlock

                endp

;       Return default data segment in AX

__GetDGROUP     PROC    FAR
                PUBLIC  @Op1_0113$qnv
@Op1_0113$qnv:
                PUBLIC  __GetDGROUP
                mov     ax, DGROUP
                ret
                endp

;------------------------------------------------------------------
;  Loop through a startup/exit (SE) table,
;  calling functions in order of priority.
;  ES:SI is assumed to point to the beginning of the SE table
;  ES:DI is assumed to point to the end of the SE table
;  First 64 priorities are reserved by Borland
;------------------------------------------------------------------
PNEAR           EQU     0
PFAR            EQU     1
NOTUSED         EQU     0ffh

SE              STRUC
calltype        db      ?                       ; 0=near,1=far,ff=not used
priority        db      ?                       ; 0=highest,ff=lowest
addrlow         dw      ?
addrhigh        dw      ?
SE              ENDS

Initialize      proc near
@@Start:        mov     ax,100h                 ;start with lowest priority
                mov     dx,di                   ;set sentinel to end of table
                mov     bx,si                   ;bx = start of table

@@TopOfTable:   cmp     bx,di                   ;and the end of the table?
                je      @@EndOfTable            ;yes, exit the loop
                cmp     es:[bx.calltype],NOTUSED;check the call type
                je      @@Next
                mov     cl, es:[bx.priority]    ;move priority to CX
                xor     ch, ch
                cmp     cx,ax                   ;check the priority
                jae     @@Next                  ;too high?  skip
                mov     ax,cx                   ;keep priority
                mov     dx,bx                   ;keep index in dx
@@Next:         add     bx,SIZE SE              ;bx = next item in table
                jmp     @@TopOfTable

@@EndOfTable:   cmp     dx,di                   ;did we exhaust the table?
                je      @@Done                  ;yes, quit
                mov     bx,dx                   ;bx = highest priority item
                cmp     es:[bx.calltype],PNEAR  ;is it near or far?
                mov     es:[bx.calltype],NOTUSED;wipe the call type
                push    es                      ;save es
                je      @@NearCall

@@FarCall:      call    DWORD PTR es:[bx.addrlow]
                pop     es                      ;restore es
                jmp     short @@Start

@@NearCall:     call    WORD PTR es:[bx.addrlow]
                pop     es                      ;restore es
                jmp     short @@Start

@@Done:         ret
                endp

Cleanup         proc near
@@Start:        mov     ah,0                    ;start with highest priority
                mov     dx,di                   ;set sentinel to end of table
                mov     bx,si                   ;bx = start of table

@@TopOfTable:   cmp     bx,di                   ;and the end of the table?
                je      @@EndOfTable            ;yes, exit the loop
                cmp     es:[bx.calltype],NOTUSED;check the call type
                je      @@Next
                cmp     es:[bx.priority],ah     ;check the priority
                jb      @@Next                  ;too low?  skip
                mov     ah,es:[bx.priority]     ;keep priority
                mov     dx,bx                   ;keep index in dx
@@Next:         add     bx,SIZE SE              ;bx = next item in table
                jmp     @@TopOfTable

@@EndOfTable:   cmp     dx,di                   ;did we exhaust the table?
                je      @@Done                  ;yes, quit
                mov     bx,dx                   ;bx = highest priority item
                cmp     es:[bx.calltype],PNEAR  ;is it near or far?
                mov     es:[bx.calltype],NOTUSED;wipe the call type
                push    es                      ;save es
                je      @@NearCall

@@FarCall:      call    DWORD PTR es:[bx.addrlow]
                pop     es                      ;restore es
                jmp     short @@Start

@@NearCall:     call    WORD PTR es:[bx.addrlow]
                pop     es                      ;restore es
                jmp     short @@Start

@@Done:         ret
                endp

                ends
                end LibEntry
