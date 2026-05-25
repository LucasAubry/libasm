global ft_strdup
extern malloc
extern ft_strlen
extern ft_strcpy

section .text
ft_strdup:
    cmp rdi, 0              ; Vérifier si la chaîne source est NULL
    je _error_null

    push rdi                ; Sauvegarder la chaîne source sur la pile
    
    call ft_strlen          ; Mesurer la longueur (résultat dans rax)
    inc rax                 ; +1 pour le '\0' de fin
    
    mov rdi, rax            ; Préparer la taille pour malloc
    call malloc wrt ..plt   ; Allouer la mémoire (pointeur renvoyé dans rax)
    
    cmp rax, 0              ; Malloc a-t-il échoué (rax == NULL) ?
    je _error_malloc

    mov rdi, rax            ; rdi = destination (nouvelle mémoire allouée)
    pop rsi                 ; rsi = source (récupérée depuis la pile)
    call ft_strcpy          ; Copier la chaîne (ft_strcpy renvoie le pointeur de base dans rax)
	;strcpy a en argument rdi et rsi psk lordre des argument cest rdi, rsi, rdx, rcx, r8, r9 ...)
    ret                     ; Retourner rax

_error_malloc:
    pop rdi                 ; Nettoyer la pile si malloc échoue
_error_null:
    mov rax, 0              ; Renvoyer NULL
    ret
