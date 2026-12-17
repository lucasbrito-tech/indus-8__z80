
SECTION code_user

PUBLIC _uart_init
PUBLIC _uart_send
PUBLIC _uart_receive
PUBLIC _uart_available
PUBLIC _uart_wait_tx_complete
PUBLIC _uart_receive_timeout
PUBLIC _rs485_transmit
PUBLIC _rs485_receive

_uart_init:
    LD A,$80
    OUT ($0B),A
    LD A,$0C
    OUT ($08),A
    XOR A
    OUT ($09),A
    LD A,$03
    OUT ($0B),A
    XOR A
    OUT ($09),A
    LD A,$03
    OUT ($0C),A
    CALL _rs485_receive
    RET

_rs485_transmit:
    LD A,$0F
    OUT ($03),A
    RET

_rs485_receive:
    LD A,$0E
    OUT ($03),A
    RET

_uart_send:
UART_SEND_WAIT:
    IN A,($0D)
    AND $20
    JR Z,UART_SEND_WAIT
    LD A,L
    OUT ($08),A
    RET

_uart_wait_tx_complete:
UART_TX_COMPLETE_WAIT:
    IN A,($0D)
    AND $40
    JR Z,UART_TX_COMPLETE_WAIT
    RET

_uart_receive:
UART_RX_WAIT:
    IN A,($0D)
    AND $01
    JR Z,UART_RX_WAIT
    IN A,($08)
    LD L,A
    RET

_uart_available:
    IN A,($0D)
    AND $01
    LD L,0
    RET Z
    INC L
    RET

; ------------------------------------------------
; Recebe um byte com limite de espera.
;
; Retorno:
; HL = 0000h : timeout
; HL = 01XXh : sucesso, XX = byte recebido
;
; BC funciona como contador de tentativas.
; O tempo real depende do clock do Z80.
; ------------------------------------------------

_uart_receive_timeout:
    LD BC,$FFFF

UART_TIMEOUT_LOOP:
    IN A,($0D)
    AND $01
    JR NZ,UART_TIMEOUT_RECEIVED

    DEC BC
    LD A,B
    OR C
    JR NZ,UART_TIMEOUT_LOOP

    LD HL,$0000
    RET

UART_TIMEOUT_RECEIVED:
    IN A,($08)
    LD L,A
    LD H,$01
    RET
