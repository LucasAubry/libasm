global ft_strcmp

section .text
ft_strcmp:
    mov rax, 0              ; rax stockera le caractère de s1
    mov rcx, 0              ; rcx stockera le caractère de s2

_loop:
    mov al, byte [rdi]      ; Prendre le caractère de s1 [] = contenu a cette adresse
    mov cl, byte [rsi]      ; Prendre le caractère de s2
    
    cmp al, 0               ; Sommes-nous à la fin de s1 ?
    je _end                 ; Si oui, on termine et on compare
    
    cmp al, cl              ; Les deux caractères sont-ils différents ?
    jne _end                ; Si oui, on termine et on compare
    
    inc rdi                 ; Avancer dans s1
    inc rsi                 ; Avancer dans s2
    jmp _loop               ; Recommencer

_end:
    sub rax, rcx            ; Soustraire s2 de s1 pour le résultat (rax - rcx)
    ret                     ; Retourner le résultat
