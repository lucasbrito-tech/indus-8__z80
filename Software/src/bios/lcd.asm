
; ============================================================
; Rotinas iniciais do display ST7920
; Computador INDUS-8
;
; 8255:
; PA = dados do LCD
; PC4 = RS
; PC5 = E
; PC6 = RESET
; PC7 = MAX485 em recepcao
; ============================================================

SECTION code_user

PUBLIC _lcd_test

; ============================================================
; FUNCAO CHAMADA PELO PROGRAMA C
; ============================================================

_lcd_test:

    ; Configura o 8255
    LD A,$81
    OUT ($03),A

    ; Mantem LCD em reset
    LD A,$00
    OUT ($02),A
    CALL DELAY_SHORT

    ; Libera reset
    LD A,$40
    OUT ($02),A
    CALL DELAY_SHORT

    ; Inicializa ST7920
    LD A,$30
    CALL LCD_CMD

    LD A,$0C
    CALL LCD_CMD

    LD A,$01
    CALL LCD_CMD
    CALL DELAY_SHORT

    LD A,$06
    CALL LCD_CMD

    ; Posiciona cursor no inicio da primeira linha
    LD A,$80
    CALL LCD_CMD

    ; Escreve mensagem
    LD HL,TEXTO_TESTE
    CALL LCD_PRINT

    RET


; ============================================================
; ENVIA COMANDO AO LCD
; Entrada: A = comando
; ============================================================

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


; ============================================================
; ENVIA CARACTERE AO LCD
; Entrada: A = caractere
; ============================================================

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


; ============================================================
; ESCREVE STRING TERMINADA EM ZERO
; Entrada: HL = endereco da string
; ============================================================

LCD_PRINT:

LCD_PRINT_LOOP:

    LD A,(HL)

    OR A
    RET Z

    CALL LCD_DATA

    INC HL

    JP LCD_PRINT_LOOP


; ============================================================
; ATRASO CURTO
; ============================================================

DELAY_SHORT:

    LD BC,$0BB8

DELAY_SHORT_LOOP:

    DEC BC

    LD A,B
    OR C

    JP NZ,DELAY_SHORT_LOOP

    RET


; ============================================================
; TEXTO DE TESTE
; ============================================================

TEXTO_TESTE:

    defb "Z88DK + Z80 OK",0
