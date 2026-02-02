INCLUDE 'EMU8086.INC'
.MODEL SMALL
.STACK 100H

.DATA
    BIN         DB 8 DUP (?)      
    BIN_LEN     DB 0
    MSG1        DB "Enter binary number: $"
    MSG2        DB 0DH,0AH,"Binary is a palindrome$"
    MSG3        DB 0DH,0AH,"Binary is not a palindrome$"

.CODE
MAIN PROC
    MOV AX, @DATA
    MOV DS, AX

    MOV AH, 9
    LEA DX, MSG1
    INT 21H

    MOV BIN_LEN, 0        

READ_BIN:
    MOV AH, 1
    INT 21H
    CMP AL, 13              
    JE DONE_READ

    CMP AL, '0'
    JL INVALID_CHAR
    CMP AL, '1'
    JG INVALID_CHAR          
    
    MOV BL, BIN_LEN
    MOV BIN[BX], AL
    INC BIN_LEN

    PUSH AX

    JMP READ_BIN

DONE_READ:
    MOV CL, BIN_LEN          
    MOV CH, 0
    MOV SI, 0               

CHECK_LOOP:
    CMP CL, 0
    JE IS_PALIN              

    POP AX
    MOV AL, AL               

    MOV BL, BIN[SI]
    CMP AL, BL
    JNE NOT_PALIN

    INC SI
    DEC CL
    JMP CHECK_LOOP

IS_PALIN:
    MOV AH, 9
    LEA DX, MSG2
    INT 21H
    JMP EXIT

NOT_PALIN:
    MOV AH, 9
    LEA DX, MSG3
    INT 21H
    JMP EXIT

INVALID_CHAR:
    MOV AH, 9
    LEA DX, MSG3
    INT 21H

EXIT:
    MOV AH, 4CH
    INT 21H

MAIN ENDP
END MAIN
