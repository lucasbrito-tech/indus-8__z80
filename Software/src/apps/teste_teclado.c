
extern void lcd_init(void);
extern void lcd_clear(void);
extern void lcd_print(const char *texto) __z88dk_fastcall;
extern void lcd_line2(void);

extern unsigned char key_get(void);

void main(void)
{
    unsigned char tecla;
    char buffer[2];

    lcd_init();

    lcd_clear();

    lcd_print("TESTE TECLADO");

    lcd_line2();

    lcd_print("PRESSIONE:");

    while (1)
    {
        tecla = key_get();

        buffer[0] = tecla;
        buffer[1] = '\0';

        lcd_clear();

        lcd_print("TECLA DETECTADA");

        lcd_line2();

        lcd_print(buffer);
    }
}
