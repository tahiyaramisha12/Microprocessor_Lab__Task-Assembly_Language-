INCLUDE 'EMU8086.INC'
.MODEL SMALL
.STACK 100H

.DATA
    N   DW 0
    K   DW 0
    SUM DW 0
    MSG1 DB "Enter the value of n: $"
    MSG2 DB 0DH,0AH,"The smallest value of k is: $"

.CODE
MAIN PROC
    MOV AX, @DATA
    MOV DS, AX

    MOV AH, 9
    LEA DX, MSG1
    INT 21H                          
    
    XOR AX, AX

READ_DIGIT:
    MOV AH, 1
    INT 21H

    CMP AL, 13
    JE DONE_INPUT

    SUB AL, '0'
    MOV BL, AL

    MOV AX, N
    MOV CX, 10
    MUL CX       
    ADD AX, BX   
    MOV N, AX

    JMP READ_DIGIT

DONE_INPUT:

    MOV CX, 1       
    MOV K, 0

FIND_K:
    MOV AX, K
    ADD AX, CX
    MOV SUM, AX

    CMP AX, N
    JGE FOUND_K

    MOV K, AX
    INC CX
    JMP FIND_K

FOUND_K:
    MOV AH, 9
    LEA DX, MSG2
    INT 21H

    MOV AH, 2
    MOV DL, CL
    ADD DL, '0'
    INT 21H

EXIT:
    MOV AH, 4CH
    INT 21H

MAIN ENDP
END MAIN
