
#include "bios.h"

void main(void)
{
    lcd_init();

    lcd_clear();

    // Primeira linha
    lcd_set_cursor(0x80);
    lcd_print("INDUS-8 Z80");

    // Segunda linha
    lcd_set_cursor(0x90);
    lcd_print("BIOS LCD TESTE");

    // Terceira linha
    lcd_set_cursor(0x88);
    lcd_print("UART: OK");

    // Quarta linha
    lcd_set_cursor(0x98);
    lcd_print("TECLADO: OK");

    while (1)
    {
    }
}
