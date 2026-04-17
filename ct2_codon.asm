INCLUDE 'EMU8086.INC'
.MODEL SMALL
.STACK 100H

.DATA
    C1 DB 0
    C2 DB 0
    C3 DB 0

    COUNT DB 0
    FLAG  DB 0

    MSG1 DB 'ENTER INPUT: $'
    MSG2 DB 'PATTERN OCCURENCES: $'

.CODE
MAIN PROC
    MOV AX, @DATA
    MOV DS, AX

    MOV AH, 9
    LEA DX, MSG1
    INT 21H

READ_CHAR:
    MOV AH, 1
    INT 21H

    CMP AL, 0DH
    JE DISPLAY

    CMP AL, ' '
    JE SPACE

    CMP FLAG, 1
    JE READ_CHAR

    ; Convert ASCII to number
    SUB AL, '0'
    MOV BL, AL

    ; Shift codons (memory ? register ? memory)
    MOV AL, C2
    MOV C1, AL

    MOV AL, C3
    MOV C2, AL

    MOV C3, BL

    ; Check pattern 1-3-2
    CMP C1, 1
    JNE NEXT
    CMP C2, 3
    JNE NEXT
    CMP C3, 2
    JNE NEXT

    INC COUNT

NEXT:
    MOV FLAG, 1
    JMP READ_CHAR

SPACE:
    MOV FLAG, 0
    JMP READ_CHAR

DISPLAY:
    ; New line
    MOV AH, 2
    MOV DL, 0AH
    INT 21H
    MOV DL, 0DH
    INT 21H

    ; Display message
    MOV AH, 9
    LEA DX, MSG2
    INT 21H

    ; Display count
    MOV AL, COUNT
    ADD AL, '0'
    MOV DL, AL
    MOV AH, 2
    INT 21H

    ; Exit
    MOV AH, 4CH
    INT 21H

MAIN ENDP
END MAIN