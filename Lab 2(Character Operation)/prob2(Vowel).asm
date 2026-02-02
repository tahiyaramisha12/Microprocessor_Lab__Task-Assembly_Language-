INCLUDE 'EMU8086.INC'
.MODEL SMALL
.STACK 100H

.DATA
    CHAR DB ?
    MSG1 DB "Input: $"
    MSG2 DB "VOWEL$"
    MSG3 DB "NOT VOWEL$"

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
    JE IS_VOWEL
    CMP AL, 'E'
    JE IS_VOWEL
    CMP AL, 'I'
    JE IS_VOWEL
    CMP AL, 'O'
    JE IS_VOWEL
    CMP AL, 'U'
    JE IS_VOWEL
    CMP AL, 'a'
    JE IS_VOWEL
    CMP AL, 'e'
    JE IS_VOWEL
    CMP AL, 'i'
    JE IS_VOWEL
    CMP AL, 'o'
    JE IS_VOWEL
    CMP AL, 'u'
    JE IS_VOWEL
    
    
    JMP NOT_VOWEL
    
IS_VOWEL:
    MOV AH, 9
    LEA DX, MSG2
    INT 21H
    JMP EXIT
    
NOT_VOWEL:
    MOV AH, 9
    LEA DX, MSG3
    INT 21H
    
EXIT:
    MOV AH, 4CH
    INT 21H
    
    MAIN ENDP
END MAIN