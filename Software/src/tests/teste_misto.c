// Declara uma função que será implementada em Assembly.
// O parâmetro e o retorno são de 16 bits.
// __z88dk_fastcall determina que o parâmetro será passado em HL.
extern unsigned int soma_um(unsigned int valor) __z88dk_fastcall;

// Variável global que poderemos localizar no mapa de memória.
volatile unsigned int resultado;

void main(void)
{
    // Envia 41 para a rotina Assembly.
    // Esperamos receber 42.
    resultado = soma_um(41);

    // Mantém o programa executando.
    while (1)
    {
    }
}