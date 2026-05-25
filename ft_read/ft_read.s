section .text
    global ft_read

ft_read:
    mov     rax, 0
    syscall
    cmp     rax, 0;qunad syscall echoue le kernel retoruen une valeur negativ dans rax
    jl      _error
    ret


_error:
	mov     rdi, rax;on safe le code derreur de rax psk call qui suit ecrase ce quil y a dans rax	
	call    __errno_location wrt ..plt;elle fais rax = adresse de errno
	mov     [rax], rdi; [] cest a l'adress de cest comme * si tu veut
	mov     rax, -1
	ret

;on recuperer ladress de errno que lon met dans rax, on ecrit dedans avec les [],
;

section .data
	extern __errno_location
;en c on peut recuperer le code errno independament du return cest pour avoir le code precis derreur



;orde syscall 
;rax, rdi, rsi, rdx, r10, r8, r9

;ordre call (fonctions normales)
;rdi, rsi, rdx, rcx, r8, r9, 



