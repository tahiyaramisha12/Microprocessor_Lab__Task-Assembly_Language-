INCLUDE 'EMU8086.INC'
.MODEL SMALL
.STACK 100H

.DATA
    MSG1 DB 'ENTER INPUT: $'
    MSG2 DB 'MUTATIONS DETECTED: $'
    MSG3 DB 'INVALID NUCLEOTIDE DETECTED: $'

    PREV    DB 0
    REPEAT  DB 1
    MUT_CNT DB 0
    INV_CNT DB 0

.CODE
MAIN PROC
    MOV AX, @DATA
    MOV DS, AX

    ; Prompt message
    MOV AH, 9
    LEA DX, MSG1
    INT 21H

READ_CHAR:
    MOV AH, 1
    INT 21H
    MOV BL, AL

    ; Check ENTER key
    CMP BL, 0DH
    JE DISPLAY

    ; Check valid nucleotide
    CMP BL, 'A'
    JE VALID
    CMP BL, 'T'
    JE VALID
    CMP BL, 'G'
    JE VALID
    CMP BL, 'C'
    JE VALID

    ; Invalid nucleotide
    INC INV_CNT
    MOV REPEAT, 1
    MOV PREV, BL
    JMP READ_CHAR

VALID:
    CMP BL, PREV
    JE SAME_CHAR

    ; New character
    MOV PREV, BL
    MOV REPEAT, 1
    JMP READ_CHAR

SAME_CHAR:
    INC REPEAT
    CMP REPEAT, 3
    JNE READ_CHAR

    ; Mutation detected
    INC MUT_CNT
    JMP READ_CHAR

DISPLAY:
    ; New line
    MOV AH, 2
    MOV DL, 0AH
    INT 21H
    MOV DL, 0DH
    INT 21H

    ; Display mutation count
    MOV AH, 9
    LEA DX, MSG2
    INT 21H

    MOV AL, MUT_CNT
    ADD AL, '0'
    MOV DL, AL
    MOV AH, 2
    INT 21H

    ; New line
    MOV AH, 2
    MOV DL, 0AH
    INT 21H
    MOV DL, 0DH
    INT 21H

    ; Display invalid nucleotide count
    MOV AH, 9
    LEA DX, MSG3
    INT 21H

    MOV AL, INV_CNT
    ADD AL, '0'
    MOV DL, AL
    MOV AH, 2
    INT 21H

    ; Exit
    MOV AH, 4CH
    INT 21H

MAIN ENDP
END MAIN