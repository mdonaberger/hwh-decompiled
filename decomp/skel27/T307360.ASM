; T307360.ASM - MAIN16 ord-39 FN6 [0x0307,0x0360) = 89 B: the
; node dtor/release member (armed-entry fn 6; a RUN_TAIL far-entry
; target (39,0x0307)), DB-verbatim period TASM (ticket 003-task-ord39,
; org run 20261022-1903). WIRED 20261022 (ticket 006-task-megawire).
;
; FIXUP LEDGER (5 records): EMITTED 1 - @Op1_4106$qnv @0x0314. DEBT 4 -
; armed st2 (57,0x2944) @0x0308; ST2-SELF-DATA (39,0x0790) @0x0330 (the
; es:[bx+2] vtable-slot store; es:[bx]=0x798 literal beside it); 9a
; (7,0x0303) @0x0340; 9a (1,0x3f8a) @0x0354 (EXT1 unlanded). The 66-form
; dec dword ss:[0010h] counter + the si&1 final-release branch are
; recordless.
;
; PARITY: start 0x0307 ODD, 89 B, end 0x0360 even; SEGDEF BYTE (the odd-start law - TLINK pads WORD segdefs to even).
        .286

        EXTRN   @Op1_4106$qnv:FAR

; wiring 20261022 (ticket 006-task-megawire): the tail far-entry table's
; SELF row (39,0x0307) re-binds to this public at G2 cutover; zero bytes
        PUBLIC  FN0307

SEG39C  SEGMENT BYTE PUBLIC 'CODE'
        ASSUME  cs:SEG39C

FN0307:
                                        ; 0x0307 armed entry (b8 ff ff + 45 55 8b ec 1e 8e d8; e8-called class)
        DB 0B8h, 0FFh, 0FFh                      ; 0x0307 mov ax, 0xffff | st2@0x0308 armed-mov imm-literal debt (57,0x2944) 
        DB 45h                                   ; 0x030a inc bp
        DB 55h                                   ; 0x030b push bp
        DB 8Bh, 0ECh                             ; 0x030c mov bp, sp
        DB 1Eh                                   ; 0x030e push ds
        DB 8Eh, 0D8h                             ; 0x030f mov ds, ax
        DB 33h, 0C0h                             ; 0x0311 xor ax, ax
        CALL    FAR PTR @Op1_4106$qnv          ; 0x0313 9a +st3@0x0314 -> (1,0x4106) EMITTED
        DB 56h                                   ; 0x0318 push si
        DB 8Bh, 76h, 0Ah                         ; 0x0319 mov si, word ptr [bp + 0xa]
        DB 66h, 36h, 0FFh, 0Eh, 10h, 00h         ; 0x031c dec dword ptr ss:[0x10]
        DB 66h, 83h, 7Eh, 06h, 00h               ; 0x0322 cmp dword ptr [bp + 6], 0
        DB 74h, 32h                              ; 0x0327 je 0x35b
        DB 0C4h, 5Eh, 06h                        ; 0x0329 les bx, ptr [bp + 6]
        DB 26h, 0C7h, 47h, 02h, 00h, 00h         ; 0x032c mov word ptr es:[bx + 2], 0 | st2@0x0330 ST2-RAW self debt (39,0x79
        DB 26h, 0C7h, 07h, 98h, 07h              ; 0x0332 mov word ptr es:[bx], 0x798
        DB 6Ah, 00h                              ; 0x0337 push 0
        DB 0FFh, 76h, 08h                        ; 0x0339 push word ptr [bp + 8]
        DB 0FFh, 76h, 06h                        ; 0x033c push word ptr [bp + 6]
        DB 9Ah, 0FFh, 0FFh, 00h, 00h             ; 0x033f lcall 0, 0xffff | st3@0x0340 9a/data debt (7,0x0303) @Op7_303$qnv
        DB 83h, 0C4h, 06h                        ; 0x0344 add sp, 6
        DB 0F7h, 0C6h, 01h, 00h                  ; 0x0347 test si, 1
        DB 74h, 0Eh                              ; 0x034b je 0x35b
        DB 0FFh, 76h, 08h                        ; 0x034d push word ptr [bp + 8]
        DB 0FFh, 76h, 06h                        ; 0x0350 push word ptr [bp + 6]
        DB 9Ah, 0FFh, 0FFh, 00h, 00h             ; 0x0353 lcall 0, 0xffff | st3@0x0354 9a debt (1,0x3f8a) @Op1_3f8a$qnv EXT1 
        DB 83h, 0C4h, 04h                        ; 0x0358 add sp, 4
        DB 5Eh                                   ; 0x035b pop si
        DB 1Fh                                   ; 0x035c pop ds
        DB 5Dh                                   ; 0x035d pop bp
        DB 4Dh                                   ; 0x035e dec bp
        DB 0CBh                                  ; 0x035f retf 

SEG39C  ENDS
        END
