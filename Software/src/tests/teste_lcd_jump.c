
#include "lcd.h"

void main(void)
{
    lcd_init();

    lcd_clear();

    lcd_print("TESTE C FUNCIONA");

    while (1)
    {
    }
}
