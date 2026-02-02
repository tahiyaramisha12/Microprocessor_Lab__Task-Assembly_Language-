INCLUDE 'EMU8086.INC'
.MODEL SMALL
.STACK 100H

.DATA
    DIG1 DB ?
    DIG2 DB ?
    DIG3 DB ?
    MSG1 DB "Input digit 1: $"
    MSG2 DB "Input digit 2: $"
    MSG3 DB "Input digit 3: $"
    MSG4 DB "Sum = $"

.CODE
    MAIN PROC
    MOV AX, @DATA
    MOV DS, AX

    MOV AH,9     ;print string ending with $
    LEA DX,MSG1
    INT 21H

    MOV AH,1     ;read a character from the keyboard
    INT 21H
    MOV DIG1,AL  ; last 8 bit of AX

    MOV AH,2      ;print newline  print a character
    MOV DL,0AH     ;line feed
    INT 21H
    MOV DL,0DH      ;carriage return
    INT 21H


    MOV AH,9
    LEA DX,MSG2
    INT 21H

    MOV AH,1
    INT 21H
    MOV DIG2,AL

    MOV AH,2
    MOV DL,0AH
    INT 21H
    MOV DL,0DH
    INT 21H


    MOV AH,9
    LEA DX,MSG3
    INT 21H

    MOV AH,1
    INT 21H
    MOV DIG3,AL

    MOV AH,2
    MOV DL,0AH
    INT 21H
    MOV DL,0DH
    INT 21H


    MOV AL, DIG1
    SUB AL, '0'    ;ascii to number convert
    MOV BL, AL

    MOV AL, DIG2
    SUB AL, '0'
    ADD BL, AL

    MOV AL, DIG3
    SUB AL, '0'       
    ADD BL, AL  


    MOV AH,9
    LEA DX,MSG4
    INT 21H

    ADD BL, '0'      ;number converted to ascii
    MOV DL, BL
    MOV AH, 2               ;print single character
    INT 21H


    MOV AH,4Ch        ;exit
    INT 21H            

MAIN ENDP
END MAIN
