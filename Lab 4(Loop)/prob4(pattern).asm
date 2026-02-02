INCLUDE 'EMU8086.INC'
.MODEL SMALL
.STACK 100H
.DATA
    N DB ?
    MSG1 DB "Enter the value of n: $"
    SPACE DB " $"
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
    
    MOV CL, 1         
    MOV BL, N     
    
ROW_LOOP:
    MOV AL, N
    SUB AL, CL
    MOV CH, AL
    
PRINT_SPACES:
    CMP CH, 0
    JE PRINT_NUMBERS
    MOV AH, 2
    MOV DL, ' '
    INT 21H
    DEC CH
    JMP PRINT_SPACES
    
PRINT_NUMBERS:
    MOV DH, CL         
    MOV CH, CL       
    
PRINT_NUM_LOOP:
    MOV AL, DH
    ADD AL, '0'
    MOV AH, 2
    MOV DL, AL
    INT 21H
    
    DEC CH
    CMP CH, 0
    JE NEXT_ROW
    MOV AH, 2
    MOV DL, ' '
    INT 21H
    
    INC DH     
    JMP PRINT_NUM_LOOP
    
NEXT_ROW:
    MOV AH, 2
    MOV DL, 0AH
    INT 21H
    MOV DL, 0DH
    INT 21H
    
    INC CL
    MOV AL, N
    INC AL
    CMP CL, AL
    JNE ROW_LOOP
    
    MOV AH, 4CH
    INT 21H
END MAIN