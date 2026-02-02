INCLUDE 'EMU8086.INC'
.MODEL SMALL
.STACK 100H

.DATA
    N DB ?
    MSG1 DB "Enter the value of n: $"
    MSG2 DB "Natural numbers in reverse order: $"
    SPACE DB " $"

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
    MOV N, AL
    
    MOV AH, 2
    MOV DL, 0AH
    INT 21H
    MOV DL, 0DH
    INT 21H
 
    MOV AH, 9
    LEA DX, MSG2
    INT 21H
    
    MOV BL, N
    
REVERSE_LOOP:
    TEST BL, 1     
    JZ EVEN 
   
    MOV DL, BL
    ADD DL, '0'     
    MOV AH, 2
    INT 21H
    
    MOV AH, 9
    LEA DX, SPACE
    INT 21H
    
    CMP BL, 1
    JLE END_LOOP  
    
EVEN:
    DEC BL
    CMP BL, 0
    JG REVERSE_LOOP 
    
END_LOOP:
    MOV AH, 4CH
    INT 21H
    
    MAIN ENDP
END MAIN   