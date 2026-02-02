INCLUDE 'EMU8086.INC'
.MODEL SMALL
.STACK 100H

.DATA
    NUM     DB 0
    COUNT   DB 0
    MSG1    DB "Enter a number: $"
    MSG2    DB 0DH,0AH,"Total set bits: $"

.CODE
MAIN PROC
    MOV AX, @DATA
    MOV DS, AX

    MOV AH, 9
    LEA DX, MSG1
    INT 21H

    MOV NUM, 0

READ_NUM:
    MOV AH, 1
    INT 21H

    CMP AL, 13
    JE DONE_READ

    SUB AL, '0'
    MOV BL, AL

    MOV AL, NUM
    MOV AH, 0
    MOV CL, 10
    MUL CL
    ADD AL, BL
    MOV NUM, AL
    JMP READ_NUM

DONE_READ:
    MOV COUNT, 0
    MOV AL, NUM
    MOV CL, 8

COUNT_LOOP:
    SHR AL, 1
    JNC NO_CARRY
    INC COUNT

NO_CARRY:
    DEC CL
    JNZ COUNT_LOOP

    MOV AH, 9
    LEA DX, MSG2
    INT 21H

    MOV AL, COUNT
    ADD AL, '0'
    MOV DL, AL
    MOV AH, 2
    INT 21H

    MOV AH, 4CH
    INT 21H

MAIN ENDP
END MAIN
