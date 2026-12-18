
#include "bios.h"

void main(void)
{
    unsigned char tecla;
    unsigned char resposta[13];

    lcd_init();
    uart_init();

    while (1)
    {
        lcd_clear();
        lcd_print("INDUS-8 RS485");
        lcd_line2();
        lcd_print("PRESSIONE TECLA");

        tecla = key_get();

        lcd_clear();
        lcd_print("AGUARDANDO...");

        // Transmissao
        rs485_transmit();

        uart_send(tecla);
        uart_wait_tx_complete();

        // Recepcao
        rs485_receive();

        for (unsigned char i = 0; i < 12; i++)
        {
            resposta[i] = uart_receive();
        }

        resposta[12] = '\0';

        // Apresentacao
        lcd_clear();
        lcd_print("RESPOSTA ARDUINO");
        lcd_line2();
        lcd_print((const char *)resposta);
    }
}
