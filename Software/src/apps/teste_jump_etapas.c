
#include "lcd.h"

#define BIOS_LCD_INIT  ((void (*)(void))0x7F00)
#define BIOS_LCD_CLEAR ((void (*)(void))0x7F03)

void main(void)
{
    /* Etapa 1: inicialização direta da BIOS */
    lcd_init();
    lcd_clear();
    lcd_print("ETAPA 1 OK");

    /* Etapa 2: chamada indireta pela tabela */
    BIOS_LCD_CLEAR();

    /* Etapa 3: verificar se retornou da chamada */
    lcd_print("ETAPA 2 OK");

    while (1) {}
}
