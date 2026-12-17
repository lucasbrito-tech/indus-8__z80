
#include "lcd.h"

#define TESTE_RETORNO ((void (*)(void))0x002E)

void main(void)
{
    lcd_init();
    lcd_clear();

    lcd_print("ANTES DO SALTO");

    TESTE_RETORNO();

    lcd_clear();
    lcd_print("RETORNO OK");

    while (1) {}
}
