INCLUDE 'EMU8086.INC'
.MODEL SMALL
.STACK 100H

.DATA
    CHAR DB ?
    MSG_INPUT DB "Input: $"
    MSG_0 DB "ZERO$"
    MSG_1 DB "ONE$"
    MSG_2 DB "TWO$"
    MSG_3 DB "THREE$"
    MSG_4 DB "FOUR$"
    MSG_5 DB "FIVE$"
    MSG_6 DB "SIX$"
    MSG_7 DB "SEVEN$"
    MSG_8 DB "EIGHT$"
    MSG_9 DB "NINE$"
    MSG_10 DB "TEN$"
    MSG_11 DB "ELEVEN$"
    MSG_12 DB "TWELVE$"
    MSG_13 DB "THIRTEEN$"
    MSG_14 DB "FOURTEEN$"
    MSG_15 DB "FIFTEEN$"
    MSG_INVALID DB "INVALID$"

.CODE
    MAIN PROC
    MOV AX, @DATA
    MOV DS, AX
    
    MOV AH, 9
    LEA DX, MSG_INPUT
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
    CMP AL, '0'
    JE PRINT_0
    CMP AL, '1'
    JE PRINT_1
    CMP AL, '2'
    JE PRINT_2
    CMP AL, '3'
    JE PRINT_3
    CMP AL, '4'
    JE PRINT_4
    CMP AL, '5'
    JE PRINT_5
    CMP AL, '6'
    JE PRINT_6
    CMP AL, '7'
    JE PRINT_7
    CMP AL, '8'
    JE PRINT_8
    CMP AL, '9'
    JE PRINT_9
    CMP AL, 'A'
    JE PRINT_10
    CMP AL, 'B'
    JE PRINT_11
    CMP AL, 'C'
    JE PRINT_12
    CMP AL, 'D'
    JE PRINT_13
    CMP AL, 'E'
    JE PRINT_14
    CMP AL, 'F'
    JE PRINT_15
    
    
    JMP PRINT_INVALID
    
PRINT_0:
    MOV AH, 9
    LEA DX, MSG_0
    INT 21H
    JMP EXIT
    
PRINT_1:
    MOV AH, 9
    LEA DX, MSG_1
    INT 21H
    JMP EXIT
    
PRINT_2:
    MOV AH, 9
    LEA DX, MSG_2
    INT 21H
    JMP EXIT
    
PRINT_3:
    MOV AH, 9
    LEA DX, MSG_3
    INT 21H
    JMP EXIT
    
PRINT_4:
    MOV AH, 9
    LEA DX, MSG_4
    INT 21H
    JMP EXIT
    
PRINT_5:
    MOV AH, 9
    LEA DX, MSG_5
    INT 21H
    JMP EXIT
    
PRINT_6:
    MOV AH, 9
    LEA DX, MSG_6
    INT 21H
    JMP EXIT
    
PRINT_7:
    MOV AH, 9
    LEA DX, MSG_7
    INT 21H
    JMP EXIT
    
PRINT_8:
    MOV AH, 9
    LEA DX, MSG_8
    INT 21H
    JMP EXIT
    
PRINT_9:
    MOV AH, 9
    LEA DX, MSG_9
    INT 21H
    JMP EXIT
    
PRINT_10:
    MOV AH, 9
    LEA DX, MSG_10
    INT 21H
    JMP EXIT
    
PRINT_11:
    MOV AH, 9
    LEA DX, MSG_11
    INT 21H
    JMP EXIT
    
PRINT_12:
    MOV AH, 9
    LEA DX, MSG_12
    INT 21H
    JMP EXIT
    
PRINT_13:
    MOV AH, 9
    LEA DX, MSG_13
    INT 21H
    JMP EXIT
    
PRINT_14:
    MOV AH, 9
    LEA DX, MSG_14
    INT 21H
    JMP EXIT
    
PRINT_15:
    MOV AH, 9
    LEA DX, MSG_15
    INT 21H
    JMP EXIT
    
PRINT_INVALID:
    MOV AH, 9
    LEA DX, MSG_INVALID
    INT 21H
    
EXIT:
    MOV AH, 4CH
    INT 21H
    
    MAIN ENDP
END MAIN 