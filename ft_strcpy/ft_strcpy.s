global ft_strcpy

section .text
ft_strcpy:
    mov rax, rdi            ; Sauvegarder l'adresse de destination (rdi) dans rax pour le retour

_loop:
    mov dl, byte [rsi]      ; Prendre un caractère de la source (rsi)
    mov byte [rdi], dl      ; Le copier dans la destination (rdi)
    
    cmp dl, 0               ; Est-ce que ce caractère est le '\0' ?
    je _end                 ; Si oui, on a fini la copie
    
    inc rsi                 ; Avancer d'un caractère dans la source
    inc rdi                 ; Avancer d'un caractère dans la destination
    jmp _loop               ; Recommencer

_end:
    ret                     ; Retourner rax (l'adresse de destination de base)
