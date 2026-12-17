
#ifndef UART_H
#define UART_H

extern void uart_init(void);
extern void uart_send(unsigned char dado) __z88dk_fastcall;
extern unsigned char uart_receive(void);
extern unsigned char uart_available(void);
extern void uart_wait_tx_complete(void);
extern unsigned int uart_receive_timeout(void);

extern void rs485_transmit(void);
extern void rs485_receive(void);

#endif
