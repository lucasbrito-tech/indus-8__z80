$mapFile = "build\teste_jump_table.map"
$romFile = "build\teste_jump_table.rom"
$outputFile = "build\teste_jump_table_final.rom"

# Endereco inicial da tabela na EEPROM
$tableStart = 0x7F00

# Verifica os arquivos de entrada
if (!(Test-Path $mapFile)) {
    throw "Arquivo MAP nao encontrado: $mapFile"
}

if (!(Test-Path $romFile)) {
    throw "Arquivo ROM nao encontrado: $romFile"
}

# Carrega os enderecos das rotinas publicas da BIOS
$symbols = @{}

Get-Content $mapFile | ForEach-Object {
    if ($_ -match '^\s*_(lcd_init|lcd_clear|lcd_line2|lcd_set_cursor|lcd_print|lcd_print_uint|key_get|uart_init|uart_send|uart_receive|uart_available|uart_wait_tx_complete|uart_receive_timeout|rs485_transmit|rs485_receive)\s*=\s*\$([0-9A-Fa-f]+)') {
        $symbols[$matches[1]] = [Convert]::ToInt32($matches[2], 16)
    }
}

# Define a ordem e os nomes dos servicos
$entries = @(
    @{ Name = "BIOS_LCD_INIT";             Symbol = "lcd_init" },
    @{ Name = "BIOS_LCD_CLEAR";            Symbol = "lcd_clear" },
    @{ Name = "BIOS_LCD_LINE2";            Symbol = "lcd_line2" },
    @{ Name = "BIOS_LCD_SET_CURSOR";       Symbol = "lcd_set_cursor" },
    @{ Name = "BIOS_LCD_PRINT";            Symbol = "lcd_print" },
    @{ Name = "BIOS_LCD_PRINT_UINT";       Symbol = "lcd_print_uint" },
    @{ Name = "BIOS_KEY_GET";              Symbol = "key_get" },
    @{ Name = "BIOS_UART_INIT";            Symbol = "uart_init" },
    @{ Name = "BIOS_UART_SEND";            Symbol = "uart_send" },
    @{ Name = "BIOS_UART_RECEIVE";         Symbol = "uart_receive" },
    @{ Name = "BIOS_UART_AVAILABLE";       Symbol = "uart_available" },
    @{ Name = "BIOS_UART_WAIT_TX";         Symbol = "uart_wait_tx_complete" },
    @{ Name = "BIOS_UART_RECEIVE_TIMEOUT"; Symbol = "uart_receive_timeout" },
    @{ Name = "BIOS_RS485_TRANSMIT";      Symbol = "rs485_transmit" },
    @{ Name = "BIOS_RS485_RECEIVE";       Symbol = "rs485_receive" }
)

# Carrega a imagem original
$rom = [System.IO.File]::ReadAllBytes($romFile)

# A imagem deve ocupar exatamente 32 KB
if ($rom.Length -ne 0x8000) {
    throw "Tamanho inesperado da ROM: $($rom.Length) bytes. Esperado: 32768 bytes."
}

# Confere se todos os simbolos foram encontrados
foreach ($entry in $entries) {
    if (!$symbols.ContainsKey($entry.Symbol)) {
        throw "Simbolo nao encontrado no MAP: $($entry.Symbol)"
    }
}

# Insere uma instrucao JP (opcode C3) por servico
Write-Host ""
Write-Host "BIOS JUMP TABLE"
Write-Host "-------------------------------"

for ($i = 0; $i -lt $entries.Count; $i++) {

    $entry = $entries[$i]
    $target = $symbols[$entry.Symbol]
    $position = $tableStart + ($i * 3)

    # Instrucao Z80: JP endereco
    $rom[$position]     = 0xC3
    $rom[$position + 1] = $target -band 0xFF
    $rom[$position + 2] = ($target -shr 8) -band 0xFF

    $fixedAddress = $position.ToString("X4")
    $targetAddress = $target.ToString("X4")

    Write-Host ("{0}  ->  {1}  ({2})" -f $fixedAddress, $targetAddress, $entry.Name)
}

# Salva uma nova imagem, preservando a ROM original
[System.IO.File]::WriteAllBytes($outputFile, $rom)

Write-Host ""
Write-Host "Tabela criada com sucesso."
Write-Host "Arquivo: $outputFile"
Write-Host "Tamanho: $($rom.Length) bytes"
