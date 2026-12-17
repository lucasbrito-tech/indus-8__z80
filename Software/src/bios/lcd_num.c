
#include "lcd.h"

/*
 * Converte um numero inteiro sem sinal de 16 bits
 * para caracteres decimais e exibe no LCD.
 *
 * Faixa: 0 a 65535
 */
void lcd_print_uint(unsigned int valor)
{
    char buffer[6];
    unsigned char quantidade = 0;

    // Trata especialmente o valor zero
    if (valor == 0)
    {
        lcd_print("0");
        return;
    }

    // Extrai os digitos da direita para a esquerda
    while (valor > 0)
    {
        buffer[quantidade] = '0' + (valor % 10);

        quantidade++;

        valor = valor / 10;
    }

    // Inverte a sequencia para formar o numero correto
    while (quantidade > 0)
    {
        quantidade--;

        // Imprime um caractere por vez
        {
            char caractere[2];

            caractere[0] = buffer[quantidade];
            caractere[1] = '\0';

            lcd_print(caractere);
        }
    }
}
