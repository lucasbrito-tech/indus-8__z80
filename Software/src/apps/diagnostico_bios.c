
#include "bios.h"

/*
 * Diagnostico integrado da BIOS INDUS-8
 *
 * Testa:
 * - LCD
 * - Teclado matricial
 * - UART
 * - MAX485 / RS-485
 * - Recepcao com timeout
 */

void main(void)
{
    unsigned char tecla;
    unsigned int resposta;

    char texto_tecla[2];

    // Inicializacao dos perifericos
    lcd_init();
    uart_init();

    // Tela inicial
    lcd_clear();

    lcd_set_cursor(0x80);
    lcd_print("INDUS-8 DIAGNOSTIC");

    lcd_set_cursor(0x90);
    lcd_print("BIOS INICIADA");

    lcd_set_cursor(0x88);
    lcd_print("AGUARDANDO TECLA");

    while (1)
    {
        // Aguarda uma tecla
        tecla = key_get();

        // Prepara o caractere para exibicao
        texto_tecla[0] = tecla;
        texto_tecla[1] = '\0';

        // Atualiza a tela
        lcd_clear();

        lcd_set_cursor(0x80);
        lcd_print("INDUS-8 DIAGNOSTIC");

        lcd_set_cursor(0x90);
        lcd_print("TECLA: ");

        lcd_print(texto_tecla);

        lcd_set_cursor(0x88);
        lcd_print("ENVIANDO RS485");

        // Prepara o MAX485 para transmissao
        rs485_transmit();

        // Envia a tecla ao Arduino
        uart_send(tecla);

        // Aguarda o termino da transmissao
        uart_wait_tx_complete();

        // Retorna ao modo de recepcao
        rs485_receive();

        // Aguarda a resposta do Arduino
        resposta = uart_receive_timeout();

        // Apresenta o resultado
        lcd_set_cursor(0x98);

        if (resposta == 0)
        {
            lcd_print("RS485: TIMEOUT");
        }
        else if ((resposta & 0x00FF) == tecla)
        {
            lcd_print("RS485: OK");
        }
        else
        {
            lcd_print("RS485: ERRO");
        }
    }
}
