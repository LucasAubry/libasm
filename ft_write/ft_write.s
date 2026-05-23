global ft_write
extern __errno_location

section .text
ft_write:
    mov rax, 1              ; Numéro du syscall pour write sur Linux
    syscall                 ; Appel système
    cmp rax, 0
    jl _error               ; Si erreur (rax < 0), on gère l'erreur
    ret                     ; Sinon, retourner le nombre d'octets écrits (dans rax)

_error:
    neg rax                 ; Rendre le code d'erreur positif
    push rax                ; Sauvegarder le code d'erreur
    call __errno_location wrt ..plt ; Appeler __errno_location pour avoir l'adresse de errno
    pop rdx                 ; Récupérer le code d'erreur dans rdx
    mov [rax], edx          ; Mettre le code d'erreur dans errno (32 bits)
    mov rax, -1             ; ft_write doit renvoyer -1 en cas d'erreur
    ret
