
; =========================================================
; INDUS-8 - BOOTLOADER
; Processador: Zilog Z80
; Endereco de entrada: 0000H
; Entrada do CRT: 0100H
;
; Responsabilidades:
; 1. Preparar a pilha.
; 2. Inicializar LCD.
; 3. Inicializar UART / RS-485.
; 4. Apresentar mensagem de inicializacao.
; 5. Transferir a execucao para o CRT.
;
; BIOS Jump Table:
; 7F00H - LCD_INIT
; 7F03H - LCD_CLEAR
; 7F09H - LCD_SET_CURSOR
; 7F0CH - LCD_PRINT
; 7F15H - UART_INIT
; =========================================================

        ORG 0000H

BOOT:
        DI

        ; Inicializa a pilha no topo da SRAM.
        ; SP = 0000H representa o topo do espaco
        ; de memoria de 64 KB no Z80.
        LD SP,0000H

        ; Inicializa o LCD pela BIOS.
        CALL 07F00H

        ; Inicializa UART e coloca RS-485 em recepcao.
        CALL 07F15H

        ; Limpa o display.
        CALL 07F03H

        ; Primeira linha do LCD.
        LD L,080H
        CALL 07F09H

        LD HL,BOOT_MSG
        CALL 07F0CH

        ; Segunda linha do LCD.
        LD L,090H
        CALL 07F09H

        LD HL,BOOT_MSG2
        CALL 07F0CH

        ; Transfere a execucao para o CRT do Z88DK.
        JP 0100H

; ---------------------------------------------------------
; Mensagens
; ---------------------------------------------------------

BOOT_MSG:
        DEFB "INDUS-8 BOOT",0

BOOT_MSG2:
        DEFB "INICIANDO...",0

; =========================================================
; FIM DO BOOTLOADER
; =========================================================
