
#include "bios.h"

/*
 * INDUS-OS - Sistema operacional minimalista
 * Computador INDUS-8 / Z80
 *
 * 1 - Supervisao termica industrial
 * 2 - Diagnostico de hardware
 */

void aplicacao_supervisoria(void)
{
    unsigned char caractere;
    unsigned char indice = 0;
    unsigned char estado = 0;
    unsigned int temperatura = 0;
    unsigned int valor = 0;
    unsigned char recebeu_estado = 0;

    lcd_clear();
    lcd_set_cursor(0x80);
    lcd_print("SUPERVISAO TERMICA");
    lcd_set_cursor(0x90);
    lcd_print("Aguardando dados...");
    rs485_receive();

    while (1)
    {
        if (uart_available())
        {
            caractere = uart_receive();

            if (caractere >= '0' && caractere <= '9')
            {
                if (recebeu_estado)
                {
                    estado = caractere - '0';
                }
                else
                {
                    valor = (valor * 10) + (caractere - '0');
                }

                indice++;
            }
            else if (caractere == ',')
            {
                temperatura = valor;
                valor = 0;
                recebeu_estado = 1;
            }
            else if (caractere == '\r' || caractere == '\n')
            {
                if (indice > 0 && recebeu_estado)
                {
                    lcd_clear();

                    lcd_set_cursor(0x80);
                    lcd_print("INDUS-8 SUPERVISAO");

                    lcd_set_cursor(0x90);
                    lcd_print("TEMPERATURA: ");
                    lcd_print_uint(temperatura);
                    lcd_print(" C");

                    lcd_set_cursor(0x88);
                    lcd_print("VENTOINHA: ");

                    if (estado == 1)
                        lcd_print("LIGADA");
                    else
                        lcd_print("DESLIGADA");

                    lcd_set_cursor(0x98);
                    lcd_print("RS485: DADOS OK");
                }

                indice = 0;
                valor = 0;
                recebeu_estado = 0;
            }
        }
    }
}

/*
 * Diagnostico de hardware
 * Reaproveita o teste ja validado.
 */

void aplicacao_diagnostico(void)
{
    unsigned char tecla;
    unsigned int resposta;
    char texto_tecla[2];

    lcd_init();
    uart_init();

    lcd_clear();
    lcd_set_cursor(0x80);
    lcd_print("INDUS-8 DIAGNOSTIC");
    lcd_set_cursor(0x90);
    lcd_print("BIOS INICIADA");
    lcd_set_cursor(0x88);
    lcd_print("AGUARDANDO TECLA");

    while (1)
    {
        tecla = key_get();

        texto_tecla[0] = tecla;
        texto_tecla[1] = '\0';

        lcd_clear();
        lcd_set_cursor(0x80);
        lcd_print("INDUS-8 DIAGNOSTIC");

        lcd_set_cursor(0x90);
        lcd_print("TECLA: ");
        lcd_print(texto_tecla);

        lcd_set_cursor(0x88);
        lcd_print("ENVIANDO RS485");

        rs485_transmit();
        uart_send(tecla);
        uart_wait_tx_complete();
        rs485_receive();

        resposta = uart_receive_timeout();

        lcd_set_cursor(0x98);

        if (resposta == 0)
            lcd_print("RS485: TIMEOUT");
        else if ((resposta & 0x00FF) == tecla)
            lcd_print("RS485: OK");
        else
            lcd_print("RS485: ERRO");
    }
}

/*
 * Menu principal do INDUS-OS
 */

void main(void)
{
    unsigned char tecla;

    lcd_init();
    uart_init();
    rs485_receive();

    while (1)
    {
        lcd_clear();

        lcd_set_cursor(0x80);
        lcd_print("INDUS-8 COMPUTER");

        lcd_set_cursor(0x90);
        lcd_print("1 - SUPERVISAO");

        lcd_set_cursor(0x88);
        lcd_print("2 - DIAGNOSTICO");

        lcd_set_cursor(0x98);
        lcd_print("SELECIONE: ");

        tecla = key_get();

        if (tecla == '1')
        {
            aplicacao_supervisoria();
        }
        else if (tecla == '2')
        {
            aplicacao_diagnostico();
        }
    }
}
