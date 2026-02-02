INCLUDE 'EMU8086.INC'
.MODEL SMALL
.STACK 100H

.DATA
    A       DB ?
    B       DB ?
    MSG1    DB "Enter A: $"
    MSG2    DB 0DH,0AH,"Enter B: $"
    MSG3    DB 0DH,0AH,"After swapping: $"
    MSG4    DB 0DH,0AH, "A = $"
    MSG5    DB 0DH,0AH,"B = $"

.CODE
MAIN PROC
    MOV AX, @DATA
    MOV DS, AX

    MOV AH, 9
    LEA DX, MSG1
    INT 21H

    MOV AH, 1
    INT 21H
    SUB AL, '0'
    MOV A, AL

    MOV AH, 2
    MOV DL, 0AH
    INT 21H
    MOV DL, 0DH
    INT 21H

    MOV AH, 9
    LEA DX, MSG2
    INT 21H

    MOV AH, 1
    INT 21H
    SUB AL, '0'
    MOV B, AL

    MOV AL, A
    XOR AL, B
    MOV A, AL

    MOV AL, B
    XOR AL, A
    MOV B, AL

    MOV AL, A
    XOR AL, B
    MOV A, AL

    MOV AH, 9
    LEA DX, MSG3
    INT 21H

    MOV AH, 9
    LEA DX, MSG4
    INT 21H

    MOV AL, A
    ADD AL, '0'
    MOV DL, AL
    MOV AH, 2
    INT 21H

    MOV AH, 9
    LEA DX, MSG5
    INT 21H

    MOV AL, B
    ADD AL, '0'
    MOV DL, AL
    MOV AH, 2
    INT 21H

    MOV AH, 4CH
    INT 21H

MAIN ENDP
END MAIN
