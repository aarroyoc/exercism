default rel

section .data
; ASCII letters ordered
;          A,B,C,D,E,F,G,H,I,J,K,L,M,N,O,P,Q ,R,S,T,U,V,W,X,Y,Z
letters db 1,3,3,2,1,4,2,4,1,8,5,1,3,1,1,3,10,1,1,1,1,4,4,8,4,10

section .text
global score
score:
    xor r9d, r9d
    xor rax, rax
    lea rsi, [letters]
.loop:
    mov al, [rdi]
    cmp al, 0
    je .exit
    cmp al, 97
    jge .to_upper
.get_score:
    movzx ebx, byte [rsi + rax - 65]
    add r9d, ebx
    inc rdi
    jmp .loop
.to_upper:
    sub al, 32
    jmp .get_score
.exit:
    mov eax, r9d
    ret

%ifidn __OUTPUT_FORMAT__,elf64
section .note.GNU-stack noalloc noexec nowrite progbits
%endif
