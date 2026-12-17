; Rotina Assembly chamada pelo programa em C

SECTION code_user

PUBLIC _soma_um

_soma_um:

    ; O parâmetro recebido está no registrador HL.
    ; Incrementa HL em uma unidade.
    inc hl

    ; Retorna ao programa em C.
    ; O resultado continua em HL.
    ret