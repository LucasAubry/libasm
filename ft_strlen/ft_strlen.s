global ft_strlen

section .text
ft_strlen:
    mov rax, 0              ; Initialiser le compteur (rax) à 0

_loop:
    cmp byte [rdi + rax], 0 ; Regarder si le caractère actuel est '\0'
    je _end                 ; Si c'est le cas, on a fini
    inc rax                 ; Sinon, on incrémente le compteur
    jmp _loop               ; Et on recommence la boucle

_end:
    ret                     ; Retourner rax (la longueur)
