INCLUDE 'EMU8086.INC'
.MODEL SMALL
.STACK 100H

.DATA
    N DB ?
    MSG1 DB "Enter the value of n: $"
    STAR DB "* $"
    SPACE DB "  $"
    NEWLINE DB 0DH, 0AH, '$'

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
    
    CALL NEW_LINE
    
    MOV CH, 0           
    MOV CL, N         
    
ROW_I_LOOP:
    PUSH CX          
    MOV CL, N         
    
COL_I_LOOP:
    MOV AH, 9
    LEA DX, STAR
    INT 21H
    LOOP COL_I_LOOP
    
    CALL NEW_LINE
    POP CX             
    LOOP ROW_I_LOOP
    
    CALL NEW_LINE
    
    MOV CH, 0
    MOV CL, N        
    MOV BL, 1       
    
ROW_II_LOOP:
    PUSH CX          
    MOV CL, BL      
    
COL_II_LOOP:
    MOV AH, 9
    LEA DX, STAR
    INT 21H
    LOOP COL_II_LOOP
    
    CALL NEW_LINE
    INC BL           
    POP CX         
    LOOP ROW_II_LOOP
    
    CALL NEW_LINE
    
    MOV CH, 0
    MOV CL, N        
    MOV BL, N        
    
ROW_III_LOOP:
    PUSH CX           
    MOV CL, BL     
    
COL_III_LOOP:
    MOV AH, 9
    LEA DX, STAR
    INT 21H
    LOOP COL_III_LOOP
    
    CALL NEW_LINE
    DEC BL          
    POP CX           
    LOOP ROW_III_LOOP
    
    CALL NEW_LINE
    
    MOV CH, 0
    MOV CL, N        
    MOV BL, 1         
    
ROW_IV_LOOP:
    PUSH CX        
    
    MOV AL, N
    SUB AL, BL
    MOV BH, 0
    MOV CH, 0
    MOV CL, AL     
    
SPACE_IV_LOOP:
    CMP CL, 0
    JLE PRINT_STARS_IV
    MOV AH, 9
    LEA DX, SPACE
    INT 21H
    LOOP SPACE_IV_LOOP
    
PRINT_STARS_IV:
    MOV CH, 0
    MOV CL, BL    
    
STARS_IV_LOOP:
    MOV AH, 9
    LEA DX, STAR
    INT 21H
    LOOP STARS_IV_LOOP
    
    CALL NEW_LINE
    INC BL           
    POP CX         
    LOOP ROW_IV_LOOP
    
    CALL NEW_LINE
    
    MOV CH, 0
    MOV CL, N      
    MOV BL, N      
    
ROW_V_LOOP:
    PUSH CX          
    
    MOV AL, N
    SUB AL, BL
    MOV BH, 0
    MOV CH, 0
    MOV CL, AL       
    
SPACE_V_LOOP:
    CMP CL, 0
    JLE PRINT_STARS_V
    MOV AH, 9
    LEA DX, SPACE
    INT 21H
    LOOP SPACE_V_LOOP
    
PRINT_STARS_V:
    MOV CH, 0
    MOV CL, BL       
    
STARS_V_LOOP:
    MOV AH, 9
    LEA DX, STAR
    INT 21H
    LOOP STARS_V_LOOP
    
    CALL NEW_LINE
    DEC BL           
    POP CX           
    LOOP ROW_V_LOOP
    
    CALL NEW_LINE
    
    MOV CH, 0
    MOV CL, N         
    MOV BL, N        
    DEC BL         
    
ROW_VI_LOOP:
    PUSH CX           
    PUSH BX           
    
    MOV CH, 0
    MOV CL, BL       
    
SPACE_VI_LOOP:
    CMP CL, 0
    JLE PRINT_STARS_VI
    MOV AH, 9
    LEA DX, SPACE
    INT 21H
    DEC CL
    JNZ SPACE_VI_LOOP
    
PRINT_STARS_VI:
    MOV CH, 0
    MOV CL, N      
    
STARS_VI_LOOP:
    MOV AH, 9
    LEA DX, STAR
    INT 21H
    LOOP STARS_VI_LOOP
    
    CALL NEW_LINE
    POP BX           
    DEC BX           
    POP CX           
    LOOP ROW_VI_LOOP
    
    MOV AH, 4CH
    INT 21H
    
    MAIN ENDP

NEW_LINE PROC
    MOV AH, 9
    LEA DX, NEWLINE
    INT 21H
    RET
NEW_LINE ENDP

END MAIN