INCLUDE 'EMU8086.INC'
.MODEL SMALL
.STACK 100H

.DATA
    CHAR DB ?
    COUNT DB 0
    WORD DB 0        
    MSG1 DB "Enter a string: $"
    MSG2 DB "Total words: $"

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
    MOV CHAR, AL

    CMP AL, 0DH      
    JE DISPLAY

    CMP AL, ' '
    JE SPACE

    CMP WORD, 1
    JE READ_CHAR

    INC COUNT
    MOV WORD, 1
    JMP READ_CHAR

SPACE:
    MOV WORD, 0
    JMP READ_CHAR

DISPLAY:
    MOV AH, 2
    MOV DL, 0AH
    INT 21H
    MOV DL, 0DH
    INT 21H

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
