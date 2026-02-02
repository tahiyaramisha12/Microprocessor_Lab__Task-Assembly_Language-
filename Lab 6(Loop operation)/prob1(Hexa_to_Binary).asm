INCLUDE 'EMU8086.INC'
.MODEL SMALL
.STACK 100H

.DATA
    HEX_INPUT   DB 5 DUP (?)     
    HEX_LEN     DB 0
    BINARY_STR  DB 17 DUP (?)  
    MSG1        DB "ENTER THE DNA SIGNATURE (0 TO FFFF): $"
    MSG2        DB 0DH,0AH,"ILLEGAL HEX DIGIT, TRY AGAIN: $"
    MSG3        DB 0DH,0AH,"IN BINARY IT IS $"

.CODE
MAIN PROC
    MOV AX, @DATA
    MOV DS, AX
    
    MOV AH, 9
    LEA DX, MSG1
    INT 21H
    
    MOV HEX_LEN, 0
    
READ_HEX:
    MOV AH, 1
    INT 21H
    
    CMP AL, 13             
    JE CONVERT_TO_BINARY
    
    CMP AL, '0'
    JL INVALID_HEX
    CMP AL, '9'
    JLE VALID_DIGIT
    CMP AL, 'A'
    JL INVALID_HEX
    CMP AL, 'F'
    JG INVALID_HEX
    
VALID_DIGIT:
    MOV BL, HEX_LEN
    CMP BL, 4              
    JGE INVALID_HEX
    
    MOV HEX_INPUT[BX], AL
    INC HEX_LEN
    JMP READ_HEX
    
INVALID_HEX:
    MOV AH, 9
    LEA DX, MSG2
    INT 21H
    MOV HEX_LEN, 0
    JMP READ_HEX
    
CONVERT_TO_BINARY:
    CMP HEX_LEN, 0          
    JE EXIT
    
    MOV AH, 9
    LEA DX, MSG3
    INT 21H
    
    MOV SI, 0              
    MOV DI, 0              
    
CONVERT_LOOP:
    MOV BL, HEX_LEN
    CMP SI, BX
    JGE DONE_CONVERT
    
    MOV AL, HEX_INPUT[SI]
    
    CMP AL, '9'
    JLE NUMERIC
    SUB AL, 7            
NUMERIC:
    SUB AL, '0'
    
    MOV BL, AL
    AND BL, 08H
    SHR BL, 3
    ADD BL, '0'
    MOV BINARY_STR[DI], BL
    INC DI
    
    MOV BL, AL
    AND BL, 04H
    SHR BL, 2
    ADD BL, '0'
    MOV BINARY_STR[DI], BL
    INC DI
    
    MOV BL, AL
    AND BL, 02H
    SHR BL, 1
    ADD BL, '0'
    MOV BINARY_STR[DI], BL
    INC DI
    
    MOV BL, AL
    AND BL, 01H
    ADD BL, '0'
    MOV BINARY_STR[DI], BL
    INC DI
    
    INC SI
    JMP CONVERT_LOOP
    
DONE_CONVERT:
    MOV BINARY_STR[DI], '$'
    
    MOV AH, 9
    LEA DX, BINARY_STR
    INT 21H
    
EXIT:
    MOV AH, 4CH
    INT 21H

MAIN ENDP
END MAIN
