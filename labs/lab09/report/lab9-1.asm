%include 'in_out.asm'

SECTION .data
    msg:    DB 'Введите x: ', 0
    result: DB '2x+7=', 0

SECTION .bss
    x:      RESB 80
    res:    RESB 80

SECTION .text
GLOBAL _start
_start:

;--------------------------------------------------------
; Основная программа
;--------------------------------------------------------

    mov eax, msg
    call sprint

    mov ecx, x
    mov edx, 80
    call sread

    mov eax, x
    call atoi

    call _calc          ; Вызов подпрограммы _calc

    mov eax, result
    call sprint
    mov eax, [res]
    call iprintLF

    call quit

;--------------------------------------------------------
; Подпрограмма вычисления
; выражения "2x+7"
;--------------------------------------------------------
_calc:
    call _subcalc       ; Вызов подпрограммы _subcalc

    mov  ebx, 2
    mul  ebx
    add  eax, 7
    mov  [res], eax
    ret                 ; Выход из подпрограммы

;--------------------------------------------------------
; Подпрограмма вычисления
; выражения "3x-1"
;--------------------------------------------------------
_subcalc:
    mov  ecx, 3
    mul  ecx
    sub  eax, 1
    ret                 ; Выход из подпрограммы