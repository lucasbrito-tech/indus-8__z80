# indus-8__z80

Projeto do computador de 8 bits INDUS-8, baseado no processador Z80, desenvolvido para a disciplina de C1AOC do IFSP - Campus Guarulhos (Pós-Graduação em Computação Aplicada, eixo Indústria).

O firmware inclui um bootloader, uma BIOS para LCD, teclado e comunicação UART/RS-485, e o INDUS-OS, com menu para supervisão térmica e diagnóstico. Os programas em `src/tests/` são firmwares independentes para testes em hardware; não são testes automatizados de computador.

## Organização

```text
src/
  apps/       Aplicações do computador, incluindo o INDUS-OS
  bios/       Rotinas de LCD, teclado e UART/RS-485
  boot/       Código-fonte do bootloader
  include/    Interfaces C da BIOS
  tests/      Firmwares e exemplos de teste
docs/         Documentação, como o mapa de memória
build/        Arquivos gerados pela compilação (não versionados)
```

Os scripts PowerShell na raiz montam imagens ROM a partir dos arquivos gerados em `build/`. As ROMs finais podem ser distribuídas em Releases do GitHub, em vez de manter binários de compilação no repositório.
