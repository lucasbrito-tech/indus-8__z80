
#include "lcd.h"

#define BIOS_LCD_INIT  ((void (*)(void))0x7F00)
#define BIOS_LCD_CLEAR ((void (*)(void))0x7F03)

void main(void)
{
    BIOS_LCD_INIT();

    BIOS_LCD_CLEAR();

    lcd_print("JUMP TABLE OK");

    while (1)
    {
    }
}
