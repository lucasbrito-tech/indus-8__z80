
extern void lcd_init(void);
extern void lcd_clear(void);
extern void lcd_print(const char *texto) __z88dk_fastcall;
extern void lcd_line2(void);

extern unsigned char key_get(void);

extern void uart_init(void);
extern void uart_send(unsigned char dado) __z88dk_fastcall;
extern unsigned char uart_receive(void);
extern void uart_wait_tx_complete(void);

extern void rs485_transmit(void);
extern void rs485_receive(void);

void main(void)
{
    unsigned char tecla;
    unsigned char resposta[13];

    lcd_init();
    uart_init();

    while (1)
    {
        lcd_clear();
        lcd_print("INDUS-8 RS485");
        lcd_line2();
        lcd_print("PRESSIONE TECLA");

        tecla = key_get();

        // Transmissao
        rs485_transmit();
        uart_send(tecla);
        uart_wait_tx_complete();

        // Retorna para recepcao
        rs485_receive();

        // Indica que esta aguardando
        lcd_clear();
        lcd_print("AGUARDANDO...");
        
        // Recebe os 12 caracteres
        for (unsigned char i = 0; i < 12; i++)
        {
            resposta[i] = uart_receive();
        }

        resposta[12] = '\0';

        // Exibe resposta
        lcd_clear();
        lcd_print("RESPOSTA ARDUINO");
        lcd_line2();
        lcd_print((const char *)resposta);
    }
}
