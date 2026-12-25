%include "debug.mac"

section .text
global distance
distance:
    ; Provide your implementation here
    ; The function has type signature int distance(const char *strand1, const char *strand2)
    ; The return value is of type int, which is a 32-bit signed integer
    ; Each argument is the address of a read-only NUL-terminated sequence of bytes stored in memory
    mov r13, rdi
    call length
    mov r12, rax
    mov rdi, rsi
    call length
    mov r14, rax

    cmp r12, r14
    jne .exit_error

    mov rdi, r13
    xor r9d, r9d

.loop:
    mov al, [rdi]
    mov bl, [rsi]
    debugd8 bl, al
    cmp al, 0
    je .exit
    cmp al, bl
    jne .sum
    inc rdi
    inc rsi
    jmp .loop
.sum:
    inc r9d
    inc rdi
    inc rsi
    jmp .loop
.exit:
    mov eax, r9d
    ret
    
.exit_error:
    mov eax, -1
    ret

length:
    xor r9, r9
.loop:
    mov al, [rdi]
    cmp al, 0
    je .exit
    inc r9
    inc rdi
    jmp .loop
.exit:
    mov rax, r9
    ret
    
%ifidn __OUTPUT_FORMAT__,elf64
section .note.GNU-stack noalloc noexec nowrite progbits
%endif
