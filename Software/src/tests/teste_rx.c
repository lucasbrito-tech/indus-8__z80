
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

    // Tela inicial
    lcd_clear();
    lcd_print("INDUS-8 RS485");
    lcd_line2();
    lcd_print("PRESSIONE TECLA");

    while (1)
    {
        // Aguarda uma tecla do usuario
        tecla = key_get();

        // Prepara a tela antes da comunicacao
        lcd_clear();
        lcd_print("AGUARDANDO...");
        
        // Transmite a tecla ao Arduino
        rs485_transmit();
        uart_send(tecla);
        uart_wait_tx_complete();

        // Muda o MAX485 para recepcao
        rs485_receive();

        // Recebe imediatamente os 12 caracteres
        for (unsigned char i = 0; i < 12; i++)
        {
            resposta[i] = uart_receive();
        }

        // Finaliza a string
        resposta[12] = '\0';

        // Apresenta a resposta recebida
        lcd_clear();
        lcd_print("RESPOSTA ARDUINO");
        lcd_line2();
        lcd_print((const char *)resposta);

        // Aguarda a proxima tecla.
        // A resposta permanece visivel enquanto isso.
    }
}
