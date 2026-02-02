.MODEL SMALL
.STACK 100H
.DATA
    M       DW 0
    N       DW 0
    MSG1    DB "Enter M: $"
    MSG2    DB 0DH,0AH,"Enter N: $"
    MSG3    DB 0DH,0AH,"GCD = $"
.CODE
MAIN PROC
    MOV AX, @DATA
    MOV DS, AX
    
    MOV AH, 9
    LEA DX, MSG1
    INT 21H
    CALL READ_NUM
    MOV M, AX
    
    MOV AH, 9
    LEA DX, MSG2
    INT 21H
    CALL READ_NUM
    MOV N, AX
    
GCD_LOOP:
    MOV BX, N
    CMP BX, 0
    JE DONE
    
    MOV AX, M
    XOR DX, DX
    DIV BX              
    
    MOV AX, N
    MOV M, AX          
    MOV N, DX         
    JMP GCD_LOOP
    
DONE:
    MOV AH, 9
    LEA DX, MSG3
    INT 21H
    MOV AX, M          
    CALL PRINT_NUM
    
    MOV AH, 4CH
    INT 21H
MAIN ENDP

READ_NUM PROC
    PUSH BX
    PUSH CX
    PUSH DX
    
    XOR BX, BX          
    
READ_LOOP:
    MOV AH, 1
    INT 21H
    CMP AL, 13         
    JE READ_DONE
    CMP AL, '0'
    JB READ_LOOP        
    CMP AL, '9'
    JA READ_LOOP
    
    SUB AL, '0'        
    MOV CL, AL
    XOR CH, CH
    
    MOV AX, BX
    MOV DX, 10
    MUL DX              
    ADD AX, CX         
    MOV BX, AX
    JMP READ_LOOP
    
READ_DONE:
    MOV AX, BX
    POP DX
    POP CX
    POP BX
    RET
READ_NUM ENDP

PRINT_NUM PROC
    PUSH AX
    PUSH BX
    PUSH CX
    PUSH DX
    
    MOV BX, 10
    XOR CX, CX
    
PUSH_DIGITS:
    XOR DX, DX
    DIV BX             
    PUSH DX
    INC CX
    CMP AX, 0
    JNE PUSH_DIGITS
    
PRINT_DIGITS:
    POP DX
    ADD DL, '0'
    MOV AH, 2
    INT 21H
    LOOP PRINT_DIGITS
    
    POP DX
    POP CX
    POP BX
    POP AX
    RET
PRINT_NUM ENDP

END MAIN