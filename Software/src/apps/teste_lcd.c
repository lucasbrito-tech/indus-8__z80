
extern void lcd_init(void);
extern void lcd_clear(void);
extern void lcd_print(const char *texto) __z88dk_fastcall;
extern void lcd_line2(void);

void main(void)
{
    lcd_init();

    lcd_clear();

    lcd_print("INDUS-8 / Z80");

    lcd_line2();

    lcd_print("BIOS LCD OK");

    while (1)
    {
    }
}
