
#ifndef LCD_H
#define LCD_H

extern void lcd_init(void);
extern void lcd_clear(void);
extern void lcd_print(const char *texto) __z88dk_fastcall;
extern void lcd_line2(void);
extern void lcd_set_cursor(unsigned char endereco) __z88dk_fastcall;

extern void lcd_print_uint(unsigned int valor);

#endif
