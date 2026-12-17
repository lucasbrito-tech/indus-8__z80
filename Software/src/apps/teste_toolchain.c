
/*
 * Primeiro teste com o compilador Z88DK.
 *
 * Objetivo:
 * Verificar se o compilador consegue gerar
 * um programa para o processador Z80.
 */

volatile unsigned char contador;

void main(void)
{
    contador = 0;

    while (1)
    {
        contador++;
    }
}
