%include 'in_out.asm'

SECTION .data
    prompt db 'Как Вас зовут?', 0h
    fname  db 'name.txt', 0h
    msg    db 'Меня зовут ', 0h

SECTION .bss
    name_buf resb 255

SECTION .text
global _start

_start:
    mov eax, prompt
    call sprint

    mov ecx, name_buf
    mov edx, 255
    call sread
    mov ebp, eax

    mov eax, 5
    mov ebx, fname
    mov ecx, 0x241
    mov edx, 0644
    int 80h
    mov esi, eax

    mov eax, msg
    call slen
    mov edx, eax
    mov eax, 4
    mov ebx, esi
    mov ecx, msg
    int 80h

    mov eax, 4
    mov ebx, esi
    mov ecx, name_buf
    mov edx, ebp
    int 80h

    mov eax, 6
    mov ebx, esi
    int 80h

    call quit