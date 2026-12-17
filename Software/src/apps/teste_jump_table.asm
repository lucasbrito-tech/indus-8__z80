
SECTION code_user

PUBLIC _main

; Endereços reais das funções da BIOS,
; obtidos no arquivo teste_jump_table.map.
BIOS_LCD_INIT       EQU $0270
BIOS_LCD_CLEAR      EQU $029F
BIOS_LCD_PRINT      EQU $02B3

_main:
    CALL BIOS_LCD_INIT
    CALL BIOS_LCD_CLEAR

    LD HL,MENSAGEM
    CALL BIOS_LCD_PRINT

LOOP:
    JP LOOP

MENSAGEM:
    DEFM "TESTE DIRETO OK"
    DEFB 0
