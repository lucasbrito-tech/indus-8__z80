
#include "bios.h"

void main(void)
{
    unsigned int resultado;

    // Inicializa os perifericos
    lcd_init();
    uart_init();

    lcd_clear();
    lcd_print("TESTE RS485");

    // Prepara o MAX485 para transmissao
    rs485_transmit();

    // Envia o caractere A
    uart_send('A');

    // Aguarda o envio completo do caractere
    uart_wait_tx_complete();

    // Retorna o MAX485 para modo de recepcao
    rs485_receive();

    // Aguarda a resposta do Arduino
    lcd_clear();
    lcd_print("AGUARDANDO RX");

    resultado = uart_receive_timeout();

    lcd_clear();

    if (resultado == 0)
    {
        lcd_print("TIMEOUT");
    }
    else
    {
        if ((resultado & 0x00FF) == 'A')
        {
            lcd_print("RESPOSTA OK!");
        }
        else
        {
            lcd_print("BYTE INCORRETO");
        }
    }

    while (1)
    {
    }
}
