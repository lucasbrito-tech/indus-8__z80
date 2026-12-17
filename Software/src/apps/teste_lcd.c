
/*
 * Primeiro teste de integracao:
 * C chama uma rotina Assembly que inicializa
 * o display ST7920 e escreve uma mensagem.
 */

extern void lcd_test(void);

void main(void)
{
    lcd_test();

    // Mantem o programa em execucao.
    while (1)
    {
    }
}
