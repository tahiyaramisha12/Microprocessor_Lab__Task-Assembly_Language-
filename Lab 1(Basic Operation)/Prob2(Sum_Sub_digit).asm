INCLUDE 'EMU8086.INC'
.MODEL SMALL
.STACK 100h

.DATA
    DIG1 DB ?
    DIG2 DB ?
    DIG3 DB ?

    MSG1 DB "Input A: $"
    MSG2 DB "Input B: $"
    MSG3 DB "Input C: $"
    MSG4 DB "Result = $"

.CODE
    MAIN PROC
    MOV AX, @DATA
    MOV DS, AX

    MOV AH, 9
    LEA DX, MSG1
    INT 21h

    MOV AH, 1
    INT 21h
    MOV DIG1, AL
    
    MOV AH,2
    MOV DL,0AH
    INT 21H
    MOV DL,0DH
    INT 21H

    MOV AH, 9
    LEA DX, MSG2
    INT 21h

    MOV AH, 1
    INT 21h
    MOV DIG2, AL
    
    MOV AH,2
    MOV DL,0AH
    INT 21H
    MOV DL,0DH
    INT 21H

    MOV AH, 9
    LEA DX, MSG3
    INT 21h

    MOV AH, 1
    INT 21h
    MOV DIG3, AL 
    
    MOV AH,2
    MOV DL,0AH
    INT 21H
    MOV DL,0DH
    INT 21H

    MOV AL, DIG1
    SUB AL, '0'  
    ADD AL, AL    
    MOV BL, AL    

    MOV AL, DIG2
    SUB AL, '0'
    SUB BL, AL      

    MOV AL, DIG3
    SUB AL, '0'
    ADD BL, AL     

    MOV AH, 9
    LEA DX, MSG4
    INT 21h

    ADD BL, '0'

    MOV DL, BL
    MOV AH, 2
    INT 21h

    MOV AH, 4Ch
    INT 21h
    MAIN ENDP 

END MAIN
