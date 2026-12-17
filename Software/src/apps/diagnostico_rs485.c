
extern void lcd_init(void);
extern void lcd_clear(void);
extern void lcd_print(const char *texto) __z88dk_fastcall;
extern void lcd_line2(void);

extern unsigned char key_get(void);

extern void uart_init(void);
extern void uart_send(unsigned char dado) __z88dk_fastcall;
extern void uart_wait_tx_complete(void);
extern unsigned char uart_status(void);

extern void rs485_transmit(void);
extern void rs485_receive(void);

char hexadecimal(unsigned char valor)
{
    valor &= 0x0F;

    if (valor < 10)
        return '0' + valor;

    return 'A' + valor - 10;
}

void main(void)
{
    unsigned char tecla;
    unsigned char status;
    char texto[3];

    lcd_init();
    uart_init();

    while (1)
    {
        lcd_clear();
        lcd_print("DIAG RS485");
        lcd_line2();
        lcd_print("PRESSIONE TECLA");

        tecla = key_get();

        rs485_transmit();
        uart_send(tecla);
        uart_wait_tx_complete();
        rs485_receive();

        // Aguarda um pouco pela resposta
        for (volatile unsigned int i = 0; i < 30000; i++)
        {
        }

        // Le o registrador LSR
        status = uart_status();

        texto[0] = hexadecimal(status >> 4);
        texto[1] = hexadecimal(status);
        texto[2] = '\0';

        lcd_clear();
        lcd_print("UART LSR:");

        lcd_line2();
        lcd_print(texto);

        while (1)
        {
        }
    }
}
