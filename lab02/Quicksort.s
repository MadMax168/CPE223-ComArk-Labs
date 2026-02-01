; --- Data Section ---
        ADR     R0, Data
        MOV     R1, #0
        MOV     R2, #6
        BL      QUICKSORT
        END

Data    DCD     17, 14, 65, 4, 22, 63, 11

;       --- Quicksort Procedure ---
QUICKSORT       
        CMP     R1, R2
        BGE     QS_EXIT
        STMDB   SP!, {R1, R2, LR}
        BL      PARTITION

        LDMIA   SP, {R1, R2}
        MOV     R2, R3
        SUB     R2, R2, #1
        BL      QUICKSORT

        LDMIA   SP!, {R1, R2}
        MOV     R1, R3
        ADD     R1, R1, #1
        BL      QUICKSORT

        LDMIA   SP!, {PC}

QS_EXIT MOV     PC, LR

;       --- Partition Procedure ---
PARTITION       
        LSL     R4, R2, #2
        LDR     R5, [R0, R4]
        MOV     R6, R1
        MOV     R7, R1

PART_LOOP       
        CMP     R7, R2
        BGE     PART_SWAP_PIVOT
        LSL     R8, R7, #2
        LDR     R9, [R0, R8]
        CMP     R9, R5
        BGE     NEXT_J

        LSL     R10, R6, #2
        LDR     R11, [R0, R10]
        STR     R11, [R0, R8]
        STR     R9, [R0, R10]
        ADD     R6, R6, #1

NEXT_J  ADD     R7, R7, #1
        B       PART_LOOP

PART_SWAP_PIVOT 
        LSL     R10, R6, #2
        LDR     R11, [R0, R10]
        STR     R11, [R0, R4]
        STR     R5, [R0, R10]
        MOV     R3, R6
        MOV     PC, LR