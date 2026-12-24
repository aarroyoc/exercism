section .text
global reverse
reverse:
    mov rsi, rdi
.go_till_end:
    mov al, [rsi]
    cmp al, 0
    je .end_of_str
    inc rsi
    jmp .go_till_end
.end_of_str:
    dec rsi

.do_reverse:
    cmp rsi, rdi
    jle .exit
    mov al, [rsi]
    mov ah, [rdi]
    mov [rsi], ah
    mov [rdi], al
    inc rdi
    dec rsi
    jmp .do_reverse
.exit:
    ret

%ifidn __OUTPUT_FORMAT__,elf64
section .note.GNU-stack noalloc noexec nowrite progbits
%endif
