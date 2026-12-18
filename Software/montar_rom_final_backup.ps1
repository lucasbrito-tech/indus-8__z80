
# ============================================================
# INDUS-8 - Montagem da imagem ROM final
# Bootloader + CRT + BIOS + tabela de saltos
# ============================================================

$ErrorActionPreference = "Stop"

# Descobre automaticamente a pasta onde este script esta salvo
$pastaProjeto = $PSScriptRoot

# Caminhos absolutos
$romBase = Join-Path $pastaProjeto "build\diagnostico_bios_crt0100.rom"
$mapFile = Join-Path $pastaProjeto "build\diagnostico_bios_crt0100.map"
$romFinal = Join-Path $pastaProjeto "build\indus8_diagnostico_final.rom"

Write-Host "Pasta do projeto: $pastaProjeto"

# Enderecos reservados
$enderecoBootloader = 0x0000
$enderecoTabela = 0x7F00

# ------------------------------------------------------------
# 1. Verificar arquivos
# ------------------------------------------------------------

if (!(Test-Path $romBase)) {
    throw "ROM-base nao encontrada: $romBase"
}

if (!(Test-Path $mapFile)) {
    throw "Arquivo MAP nao encontrado: $mapFile"
}

# ------------------------------------------------------------
# 2. Carregar ROM e mapa
# ------------------------------------------------------------

$rom = [System.IO.File]::ReadAllBytes($romBase)
$map = Get-Content $mapFile -Raw

if ($rom.Length -ne 32768) {
    throw "Tamanho incorreto da ROM: $($rom.Length) bytes."
}

# ------------------------------------------------------------
# 3. Funcao para extrair enderecos do MAP
# ------------------------------------------------------------

function Get-SymbolAddress {
    param (
        [string]$Symbol,
        [string]$MapContent
    )

    $pattern = '^\s*' + [regex]::Escape($Symbol) +
               '\s*=\s*\$([0-9A-Fa-f]+)'

    $match = [regex]::Match(
        $MapContent,
        $pattern,
        [System.Text.RegularExpressions.RegexOptions]::Multiline
    )

    if (!$match.Success) {
        throw "Simbolo nao encontrado no MAP: $Symbol"
    }

    return [Convert]::ToInt32($match.Groups[1].Value, 16)
}

# ------------------------------------------------------------
# 4. Verificar limite do codigo
# ------------------------------------------------------------

$codeEnd = Get-SymbolAddress "__CODE_END_head" $map

if ($codeEnd -ge $enderecoTabela) {
    throw "O codigo ultrapassa a regiao reservada para a tabela BIOS."
}

# ------------------------------------------------------------
# 5. Definir funcoes da BIOS
# ------------------------------------------------------------

$funcoes = @(
    @{ Nome = "LCD_INIT";             Simbolo = "_lcd_init" },
    @{ Nome = "LCD_CLEAR";            Simbolo = "_lcd_clear" },
    @{ Nome = "LCD_LINE2";            Simbolo = "_lcd_line2" },
    @{ Nome = "LCD_SET_CURSOR";       Simbolo = "_lcd_set_cursor" },
    @{ Nome = "LCD_PRINT";            Simbolo = "_lcd_print" },
    @{ Nome = "LCD_PRINT_UINT";       Simbolo = "_lcd_print_uint" },
    @{ Nome = "KEY_GET";              Simbolo = "_key_get" },
    @{ Nome = "UART_INIT";            Simbolo = "_uart_init" },
    @{ Nome = "UART_SEND";            Simbolo = "_uart_send" },
    @{ Nome = "UART_RECEIVE";         Simbolo = "_uart_receive" },
    @{ Nome = "UART_AVAILABLE";       Simbolo = "_uart_available" },
    @{ Nome = "UART_WAIT_TX";         Simbolo = "_uart_wait_tx_complete" },
    @{ Nome = "UART_RECEIVE_TIMEOUT"; Simbolo = "_uart_receive_timeout" },
    @{ Nome = "RS485_TRANSMIT";       Simbolo = "_rs485_transmit" },
    @{ Nome = "RS485_RECEIVE";        Simbolo = "_rs485_receive" }
)


# ------------------------------------------------------------
# 6. Inserir bootloader compilado
# ------------------------------------------------------------

$bootBin = Join-Path $pastaProjeto "build\bootloader.bin"

if (!(Test-Path $bootBin)) {
    throw "Bootloader compilado nao encontrado: $bootBin"
}

$boot = [System.IO.File]::ReadAllBytes($bootBin)

if ($boot.Length -eq 0 -or $boot.Length -gt 0x100) {
    throw "Tamanho invalido do bootloader: $($boot.Length) bytes."
}

[Array]::Copy($boot, 0, $rom, 0, $boot.Length)

Write-Host ""
Write-Host "BOOTLOADER COMPILADO:"
Write-Host "Tamanho: $($boot.Length) bytes"
Write-Host ("Bytes: " + [BitConverter]::ToString($boot))

# ------------------------------------------------------------
# 7. Montar tabela de saltos
# ------------------------------------------------------------

$offset = $enderecoTabela

Write-Host ""
Write-Host "TABELA BIOS:"
Write-Host ""

foreach ($funcao in $funcoes) {

    $destino = Get-SymbolAddress $funcao.Simbolo $map

    if ($destino -lt 0x0100 -or $destino -ge $enderecoTabela) {
        throw "Endereco invalido para $($funcao.Nome): $destino"
    }

    $baixo = $destino -band 0xFF
    $alto = ($destino -shr 8) -band 0xFF

    $rom[$offset] = 0xC3
    $rom[$offset + 1] = [byte]$baixo
    $rom[$offset + 2] = [byte]$alto

    Write-Host ("{0:X4} : JP {1:X4} - {2}" -f `
        $offset, $destino, $funcao.Nome)

    $offset += 3
}

# ------------------------------------------------------------
# 8. Salvar imagem final
# ------------------------------------------------------------

[System.IO.File]::WriteAllBytes($romFinal, $rom)

Write-Host ""
Write-Host "=========================================="
Write-Host "IMAGEM ROM GERADA COM SUCESSO!"
Write-Host "Arquivo: $romFinal"
Write-Host "Tamanho: $($rom.Length) bytes"
Write-Host ("Codigo termina em: {0:X4}H" -f $codeEnd)
Write-Host "=========================================="

# ------------------------------------------------------------
# 9. Conferir bytes
# ------------------------------------------------------------

Write-Host ""
Write-Host "BOOTLOADER:"
[BitConverter]::ToString($rom, 0, 3)

Write-Host ""
Write-Host "TABELA BIOS:"
[BitConverter]::ToString($rom, 0x7F00, 48)
