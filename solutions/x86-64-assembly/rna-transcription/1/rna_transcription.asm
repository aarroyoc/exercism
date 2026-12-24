section .text
global to_rna
to_rna:
    ; Provide your implementation here
    ; The function has type signature void to_rna(const char *strand, char *buffer)
    ; It has no return value
    ; The first argument is of type const char*, which is the address of a read-only NUL-terminated sequence of bytes stored in memory
    ; The second argument is of type char*, which is the address of a writable sequence of bytes stored in memory
    mov al, [rdi]
    cmp al, 0
    je .exit
    cmp al, 'G'
    je .save_c
    cmp al, 'C'
    je .save_g
    cmp al, 'T'
    je .save_a
    cmp al, 'A'
    je .save_u

.save_c:
    mov [rsi], 'C'
    inc rsi
    inc rdi
    jmp to_rna

.save_g:
    mov [rsi], 'G'
    inc rsi
    inc rdi
    jmp to_rna

.save_a:
    mov [rsi], 'A'
    inc rsi
    inc rdi
    jmp to_rna

.save_u:
    mov [rsi], 'U'
    inc rsi
    inc rdi
    jmp to_rna

.exit:
    mov [rsi], 0
    ret

%ifidn __OUTPUT_FORMAT__,elf64
section .note.GNU-stack noalloc noexec nowrite progbits
%endif
