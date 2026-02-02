INCLUDE 'EMU8086.INC'
.MODEL SMALL
.STACK 100H

.DATA
    CHAR DB ?
    MSG1 DB "Input: $"
    MSG2 DB "UPPERCASE LETTER$"
    MSG3 DB "NOT UPPERCASE$" 
    MSG4 DB "INVALID$"

.CODE
    MAIN PROC
    MOV AX, @DATA
    MOV DS, AX
    
    MOV AH, 9
    LEA DX, MSG1
    INT 21H
    
    MOV AH, 1
    INT 21H
    MOV CHAR, AL
    
    MOV AH, 2
    MOV DL, 0AH
    INT 21H
    MOV DL, 0DH
    INT 21H
    

    MOV AL, CHAR
    CMP AL, 'A'       
    JL NOT_UPPER      
    CMP AL, 'Z'        
    JG NOT_UPPER      
    
    MOV AH, 9
    LEA DX, MSG2
    INT 21H
    JMP EXIT
    
NOT_UPPER: 
    MOV AL, CHAR
    CMP AL, 'a'
    JL INVALID     
    CMP AL, 'z'
    JG INVALID 
    
    MOV AH, 9
    LEA DX, MSG3
    INT 21H
    JMP EXIT

INVALID:
    MOV AH, 9
    LEA DX, MSG4
    INT 21H
    
EXIT:
    MOV AH, 4CH
    INT 21H
    
    MAIN ENDP
END MAIN