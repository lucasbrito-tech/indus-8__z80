
SECTION code_user

PUBLIC _key_get

; =========================================
; KEY_GET
; Aguarda uma tecla, confirma o pressionamento
; e aguarda a liberacao.
;
; Retorno: caractere ASCII no registrador L
; =========================================

_key_get:

KEY_WAIT:
    CALL KEY_SCAN
    OR A
    JR Z,KEY_WAIT

    ; Guarda a tecla identificada
    LD D,A

    ; Debounce
    CALL DELAY_SHORT

    ; Confirma se continua pressionada
    CALL KEY_SCAN
    CP D
    JR NZ,KEY_WAIT

KEY_RELEASE:
    CALL KEY_SCAN
    OR A
    JR NZ,KEY_RELEASE

    ; Retorna o caractere em L
    LD L,D
    RET


; =========================================
; KEY_SCAN
; Varre as quatro linhas do teclado.
;
; Retorno:
; A = caractere ASCII
; A = 0 se nenhuma tecla pressionada
; =========================================

KEY_SCAN:

; ---------- LINHA 1 ----------
    LD A,$0E
    OUT ($01),A
    IN A,($02)
    AND $0F

    CP $0E
    JR Z,KEY_1
    CP $0D
    JR Z,KEY_2
    CP $0B
    JR Z,KEY_3
    CP $07
    JR Z,KEY_A

; ---------- LINHA 2 ----------
    LD A,$0D
    OUT ($01),A
    IN A,($02)
    AND $0F

    CP $0E
    JR Z,KEY_4
    CP $0D
    JR Z,KEY_5
    CP $0B
    JR Z,KEY_6
    CP $07
    JR Z,KEY_B

; ---------- LINHA 3 ----------
    LD A,$0B
    OUT ($01),A
    IN A,($02)
    AND $0F

    CP $0E
    JR Z,KEY_7
    CP $0D
    JR Z,KEY_8
    CP $0B
    JR Z,KEY_9
    CP $07
    JR Z,KEY_C

; ---------- LINHA 4 ----------
    LD A,$07
    OUT ($01),A
    IN A,($02)
    AND $0F

    CP $0E
    JR Z,KEY_STAR
    CP $0D
    JR Z,KEY_0
    CP $0B
    JR Z,KEY_HASH
    CP $07
    JR Z,KEY_D

    XOR A
    RET


; =========================================
; Tabela de conversao para ASCII
; =========================================

KEY_1:
    LD A,'1'
    RET

KEY_2:
    LD A,'2'
    RET

KEY_3:
    LD A,'3'
    RET

KEY_A:
    LD A,'A'
    RET

KEY_4:
    LD A,'4'
    RET

KEY_5:
    LD A,'5'
    RET

KEY_6:
    LD A,'6'
    RET

KEY_B:
    LD A,'B'
    RET

KEY_7:
    LD A,'7'
    RET

KEY_8:
    LD A,'8'
    RET

KEY_9:
    LD A,'9'
    RET

KEY_C:
    LD A,'C'
    RET

KEY_STAR:
    LD A,'*'
    RET

KEY_0:
    LD A,'0'
    RET

KEY_HASH:
    LD A,'#'
    RET

KEY_D:
    LD A,'D'
    RET


; =========================================
; Atraso para debounce
; =========================================

DELAY_SHORT:
    LD BC,$0BB8

DELAY_LOOP:
    DEC BC
    LD A,B
    OR C
    JP NZ,DELAY_LOOP

    RET
