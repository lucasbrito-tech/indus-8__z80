
#include "lcd.h"

void teste_retorno(void)
{
}

void main(void)
{
    volatile unsigned char *rom;
    unsigned char b0, b1, b2;

    lcd_init();
    lcd_clear();

    rom = (volatile unsigned char *)0x7F03;

    b0 = rom[0];
    b1 = rom[1];
    b2 = rom[2];

    lcd_set_cursor(0x80);
    lcd_print("LEITURA DA ROM");

    lcd_set_cursor(0x90);
    lcd_print_uint(b0);
    lcd_print(" ");
    lcd_print_uint(b1);
    lcd_print(" ");
    lcd_print_uint(b2);

    while (1) {}
}
