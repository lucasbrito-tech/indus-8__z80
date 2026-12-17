
#include "bios.h"

void main(void)
{
    lcd_init();
    lcd_clear();

    // Primeira linha
    lcd_set_cursor(0x80);
    lcd_print("TESTE NUMEROS");

    // Segunda linha: zero
    lcd_set_cursor(0x90);
    lcd_print("ZERO: ");
    lcd_print_uint(0);

    // Terceira linha: numero intermediario
    lcd_set_cursor(0x88);
    lcd_print("VALOR: ");
    lcd_print_uint(12345);

    // Quarta linha: maior valor de 16 bits
    lcd_set_cursor(0x98);
    lcd_print("MAX: ");
    lcd_print_uint(65535);

    while (1)
    {
    }
}
