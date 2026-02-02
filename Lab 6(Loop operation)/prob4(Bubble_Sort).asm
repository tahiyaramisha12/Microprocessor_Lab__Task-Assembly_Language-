INCLUDE 'EMU8086.INC'
.MODEL SMALL
.STACK 100H

.DATA
    ARR   DB 20 DUP(?)
    COUNT DB 0

    MSG1 DB 'Enter numbers: $'
    MSG2 DB 'Sorted list: $'

.CODE
MAIN PROC
    MOV AX, @DATA
    MOV DS, AX

    MOV AH, 9
    LEA DX, MSG1
    INT 21H

    LEA SI, ARR
    MOV COUNT, 0

READ_INPUT:
    MOV AH, 1
    INT 21H

    CMP AL, 0DH          
    JE SORT

    CMP AL, ' '
    JE READ_INPUT

    SUB AL, '0'         
    MOV [SI], AL
    INC SI
    INC COUNT
    JMP READ_INPUT


SORT:
    CMP COUNT, 1       
    JBE DISPLAY

    MOV BL, COUNT
    DEC BL              

OUT_LOOP:
    LEA SI, ARR
    MOV CL, BL

IN_LOOP:
    MOV AL, [SI]
    MOV DL, [SI+1]
    CMP AL, DL
    JBE NO_SWAP

    MOV [SI], DL
    MOV [SI+1], AL

NO_SWAP:
    INC SI
    DEC CL
    JNZ IN_LOOP

    DEC BL
    JNZ OUT_LOOP


DISPLAY:
    MOV AH, 2
    MOV DL, 0AH
    INT 21H
    MOV DL, 0DH
    INT 21H

    MOV AH, 9
    LEA DX, MSG2
    INT 21H

    LEA SI, ARR
    MOV CL, COUNT

PRINT_LOOP:
    MOV AL, [SI]
    ADD AL, '0'
    MOV DL, AL
    MOV AH, 2
    INT 21H

    MOV DL, ' '
    INT 21H

    INC SI
    DEC CL
    JNZ PRINT_LOOP

    MOV AH, 4CH
    INT 21H

MAIN ENDP
END MAIN
