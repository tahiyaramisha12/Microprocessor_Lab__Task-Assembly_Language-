INCLUDE 'EMU8086.INC'
.MODEL SMALL
.STACK 100H

.DATA
    N DB ?
    MSG1 DB "Enter the value of n: $"
    STAR DB "* $"
    SPACE DB "  $"

.CODE
MAIN:
    MOV AX, @DATA
    MOV DS, AX

    MOV AH, 9
    LEA DX, MSG1
    INT 21H

    MOV AH, 1
    INT 21H
    SUB AL, '0'
    MOV N, AL

    MOV AH, 2
    MOV DL, 0AH
    INT 21H
    MOV DL, 0DH
    INT 21H

    MOV CL, N

ROW1:
    MOV CH, N

COL1:
    MOV AH, 9
    LEA DX, STAR
    INT 21H
    DEC CH
    JNZ COL1

    MOV AH, 2
    MOV DL, 0AH
    INT 21H
    MOV DL, 0DH
    INT 21H

    DEC CL
    JNZ ROW1

    MOV AH, 2
    MOV DL, 0AH
    INT 21H
    MOV DL, 0DH
    INT 21H

    MOV CL, N
    MOV BL, 1

ROW2:
    MOV CH, BL

COL2:
    MOV AH, 9
    LEA DX, STAR
    INT 21H
    DEC CH
    JNZ COL2

    MOV AH, 2
    MOV DL, 0AH
    INT 21H
    MOV DL, 0DH
    INT 21H

    INC BL
    DEC CL
    JNZ ROW2

    MOV AH, 2
    MOV DL, 0AH
    INT 21H
    MOV DL, 0DH
    INT 21H

    MOV CL, N
    MOV BL, N

ROW3:
    MOV CH, BL

COL3:
    MOV AH, 9
    LEA DX, STAR
    INT 21H
    DEC CH
    JNZ COL3

    MOV AH, 2
    MOV DL, 0AH
    INT 21H
    MOV DL, 0DH
    INT 21H

    DEC BL
    DEC CL
    JNZ ROW3

    MOV AH, 2
    MOV DL, 0AH
    INT 21H
    MOV DL, 0DH
    INT 21H

    MOV CL, N
    MOV BL, 1

ROW4:
    MOV AL, N
    SUB AL, BL
    MOV CH, AL

SPACE4:
    CMP CH, 0
    JE STAR4
    MOV AH, 9
    LEA DX, SPACE
    INT 21H
    DEC CH
    JMP SPACE4

STAR4:
    MOV CH, BL

STAR4_LOOP:
    MOV AH, 9
    LEA DX, STAR
    INT 21H
    DEC CH
    JNZ STAR4_LOOP

    MOV AH, 2
    MOV DL, 0AH
    INT 21H
    MOV DL, 0DH
    INT 21H

    INC BL
    DEC CL
    JNZ ROW4

    MOV AH, 2
    MOV DL, 0AH
    INT 21H
    MOV DL, 0DH
    INT 21H

    MOV CL, N
    MOV BL, N

ROW5:
    MOV AL, N
    SUB AL, BL
    MOV CH, AL

SPACE5:
    CMP CH, 0
    JE STAR5
    MOV AH, 9
    LEA DX, SPACE
    INT 21H
    DEC CH
    JMP SPACE5

STAR5:
    MOV CH, BL

STAR5_LOOP:
    MOV AH, 9
    LEA DX, STAR
    INT 21H
    DEC CH
    JNZ STAR5_LOOP

    MOV AH, 2
    MOV DL, 0AH
    INT 21H
    MOV DL, 0DH
    INT 21H

    DEC BL
    DEC CL
    JNZ ROW5

    MOV AH, 2
    MOV DL, 0AH
    INT 21H
    MOV DL, 0DH
    INT 21H

    MOV CL, N 
    MOV BL, N
    DEC BL            

ROW6:
    MOV CH, BL

SPACE6:
    CMP CH, 0
    JE STAR6
    MOV AH, 9
    LEA DX, SPACE
    INT 21H
    DEC CH
    JMP SPACE6

STAR6:
    MOV CH, N          

STAR6_LOOP:
    MOV AH, 9
    LEA DX, STAR
    INT 21H
    DEC CH
    JNZ STAR6_LOOP

    MOV AH, 2
    MOV DL, 0AH
    INT 21H
    MOV DL, 0DH
    INT 21H

    DEC BL
    DEC CL
    JNZ ROW6


    MOV AH, 4CH
    INT 21H

END MAIN
