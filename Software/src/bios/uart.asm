
SECTION code_user

PUBLIC _uart_init
PUBLIC _uart_send
PUBLIC _uart_receive
PUBLIC _uart_available
PUBLIC _uart_wait_tx_complete
PUBLIC _rs485_transmit
PUBLIC _rs485_receive

; =========================================
; Inicializacao UART
; 9600 baud, 8N1
; Clock: 1.8432 MHz
; Divisor: 12
; =========================================

_uart_init:

    ; Habilita acesso aos divisores
    LD A,$80
    OUT ($0B),A

    ; DLL = 12
    LD A,$0C
    OUT ($08),A

    ; DLM = 0
    XOR A
    OUT ($09),A

    ; 8 bits, sem paridade, 1 stop
    LD A,$03
    OUT ($0B),A

    ; Desabilita interrupcoes
    XOR A
    OUT ($09),A

    ; MCR
    LD A,$03
    OUT ($0C),A

    ; Garante MAX485 em recepcao
    CALL _rs485_receive

    RET


; =========================================
; RS485 TRANSMIT
; PC7 = 1
; =========================================

_rs485_transmit:
    LD A,$0F
    OUT ($03),A
    RET


; =========================================
; RS485 RECEIVE
; PC7 = 0
; =========================================

_rs485_receive:
    LD A,$0E
    OUT ($03),A
    RET


; =========================================
; UART SEND
; Entrada: L = caractere
; =========================================

_uart_send:

UART_SEND_WAIT:
    IN A,($0D)
    AND $20
    JR Z,UART_SEND_WAIT

    LD A,L
    OUT ($08),A

    RET


; =========================================
; Aguarda transmissao fisica completa
; LSR bit 6 = TEMT
; =========================================

_uart_wait_tx_complete:

UART_TX_COMPLETE_WAIT:
    IN A,($0D)
    AND $40
    JR Z,UART_TX_COMPLETE_WAIT

    RET


; =========================================
; UART RECEIVE
; Aguarda um caractere
; Retorno: L = caractere
; =========================================

_uart_receive:

UART_RX_WAIT:
    IN A,($0D)
    AND $01
    JR Z,UART_RX_WAIT

    IN A,($08)
    LD L,A

    RET


; =========================================
; UART AVAILABLE
; Retorno: L = 1 se existe dado
;          L = 0 se nao existe dado
; =========================================

_uart_available:

    IN A,($0D)
    AND $01

    LD L,0
    RET Z

    INC L
    RET

PUBLIC _uart_status

; Retorna o valor completo do LSR em L

_uart_status:
    IN A,($0D)
    LD L,A
    RET