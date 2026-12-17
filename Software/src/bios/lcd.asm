
SECTION code_user

PUBLIC _lcd_init
PUBLIC _lcd_clear
PUBLIC _lcd_print
PUBLIC _lcd_line2

; -----------------------------------------
; Inicializacao do LCD e da PPI
; -----------------------------------------
_lcd_init:
    LD A,$81
    OUT ($03),A

    ; Libera o RESET do LCD
    LD A,$00
    OUT ($02),A
    CALL DELAY_SHORT

    LD A,$40
    OUT ($02),A
    CALL DELAY_SHORT

    ; Configuracao do LCD
    LD A,$30
    CALL LCD_CMD

    LD A,$0C
    CALL LCD_CMD

    LD A,$01
    CALL LCD_CMD
    CALL DELAY_SHORT

    LD A,$06
    CALL LCD_CMD

    LD A,$80
    CALL LCD_CMD

    RET

; -----------------------------------------
; Limpa o display
; -----------------------------------------
_lcd_clear:
    LD A,$01
    CALL LCD_CMD
    CALL DELAY_SHORT
    RET

; -----------------------------------------
; Posiciona na segunda linha
; -----------------------------------------
_lcd_line2:
    LD A,$90
    CALL LCD_CMD
    RET

; -----------------------------------------
; Imprime string terminada em zero
; Recebe endereco em HL
; -----------------------------------------
_lcd_print:
LCD_PRINT_LOOP:
    LD A,(HL)
    OR A
    RET Z

    CALL LCD_DATA
    INC HL
    JP LCD_PRINT_LOOP

; -----------------------------------------
; Envia comando ao LCD
; -----------------------------------------
LCD_CMD:
    PUSH AF

    OUT ($00),A

    LD A,$40
    OUT ($02),A

    LD A,$60
    OUT ($02),A

    LD A,$40
    OUT ($02),A

    POP AF
    RET

; -----------------------------------------
; Envia caractere ao LCD
; -----------------------------------------
LCD_DATA:
    PUSH AF

    OUT ($00),A

    LD A,$50
    OUT ($02),A

    LD A,$70
    OUT ($02),A

    LD A,$50
    OUT ($02),A

    POP AF
    RET

; -----------------------------------------
; Pequeno atraso
; -----------------------------------------
DELAY_SHORT:
    LD BC,$0BB8

DELAY_SHORT_LOOP:
    DEC BC
    LD A,B
    OR C
    JP NZ,DELAY_SHORT_LOOP

    RET
