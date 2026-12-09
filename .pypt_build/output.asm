format ELF64
public pypt_main
section '.text' executable align 16


; Public Functions
; End Public Functions

func_inicializa:
    push rbp
    mov rbp, rsp
    sub rsp, func_inicializa?frame

    mov rax, rdi
    mov [rbp-8], rax
    mov rax, rsi
    mov [rbp-16], rax
    mov rax, 0
    mov [rbp-24], rax
    .inicializa_while_1_cond:
        mov rax, [rbp-24]
        push rax
        mov rcx, [rbp-16]
        pop rdx
        xor rax, rax
        cmp rdx, rcx
        setl al
        cmp rax, 0
        je .inicializa_while_1_end
    .inicializa_while_1_body:
        mov rax, [rbp-8]
        push rax
        mov rdx, [rbp-24]
        imul rdx, 8
        pop rax
        add rax, rdx
        push rax
        mov rdx, 0
        pop rax
        mov [rax], rdx
        mov rax, [rbp-24]
        push rax
        mov rcx, 1
        pop rdx
        add rdx, rcx
        mov [rbp-24], rdx
    jmp .inicializa_while_1_cond
    .inicializa_while_1_end:
    mov rax, [rbp-16]
    push rax
    mov rcx, 1
    pop rdx
    shr rdx, cl
    mov rax, rdx
    mov [rbp-32], rax
    mov rax, [rbp-8]
    push rax
    mov rdx, [rbp-32]
    imul rdx, 8
    pop rax
    add rax, rdx
    push rax
    mov rdx, 1
    pop rax
    mov [rax], rdx
    mov rcx, rax
    xor rax, rax
    mov rax, rcx
func_inicializa_ret:
    mov rsp, rbp
    pop rbp
    ret
func_inicializa?frame = 32
    ; END func_inicializa

func_escreva_lista:
    push rbp
    mov rbp, rsp
    sub rsp, func_escreva_lista?frame

    mov rax, rdi
    mov [rbp-8], rax
    mov rax, rsi
    mov [rbp-16], rax
    mov rax, 0
    mov [rbp-24], rax
    .escreva_lista_while_1_cond:
        mov rax, [rbp-24]
        push rax
        mov rcx, [rbp-16]
        pop rdx
        xor rax, rax
        cmp rdx, rcx
        setl al
        cmp rax, 0
        je .escreva_lista_while_1_end
    .escreva_lista_while_1_body:
        mov rax, [rbp-8]
        push rax
        mov rdx, [rbp-24]
        imul rdx, 8
        pop rax
        add rax, rdx
        mov rcx, [rax]
        mov rax, rcx
        cmp rax, 0
        je .if_1_else
            lea rax, [dat_0]
            push rax

            pop rdi
            mov rax, rsp
            sub rsp, 16
            and rsp, -16
            push 0
            push rax
            call escreva
            pop rsp
            jmp .if_1_end
        .if_1_else:
            lea rax, [dat_1]
            push rax

            pop rdi
            mov rax, rsp
            sub rsp, 16
            and rsp, -16
            push 0
            push rax
            call escreva
            pop rsp
        .if_1_end:
        mov rax, [rbp-24]
        push rax
        mov rcx, 1
        pop rdx
        add rdx, rcx
        mov [rbp-24], rdx
    jmp .escreva_lista_while_1_cond
    .escreva_lista_while_1_end:
    lea rax, [dat_2]
    push rax

    pop rdi
    mov rax, rsp
    sub rsp, 16
    and rsp, -16
    push 0
    push rax
    call escreva
    pop rsp
    mov rcx, rax
    xor rax, rax
    mov rax, rcx
func_escreva_lista_ret:
    mov rsp, rbp
    pop rbp
    ret
func_escreva_lista?frame = 32
    ; END func_escreva_lista

func_rule110:
    push rbp
    mov rbp, rsp
    sub rsp, func_rule110?frame

    mov rax, rdi
    mov [rbp-8], rax
    mov rax, rsi
    mov [rbp-16], rax
    mov rax, rdx
    mov [rbp-24], rax
    mov rax, [rbp-8]
    push rax
    mov rcx, 1
    pop rdx
    xor rax, rax
    cmp rdx, rcx
    sete al
    cmp rax, 0
    je .logic_4_false
    mov rax, [rbp-16]
    push rax
    mov rcx, 1
    pop rdx
    xor rax, rax
    cmp rdx, rcx
    sete al
    cmp rax, 0
    je .logic_4_false
    mov rax, 1
    jmp .logic_4_end
    .logic_4_false:
    mov rax, 0
    .logic_4_end:
    cmp rax, 0
    je .logic_3_false
    mov rax, [rbp-24]
    push rax
    mov rcx, 1
    pop rdx
    xor rax, rax
    cmp rdx, rcx
    sete al
    cmp rax, 0
    je .logic_3_false
    mov rax, 1
    jmp .logic_3_end
    .logic_3_false:
    mov rax, 0
    .logic_3_end:
    cmp rax, 0
    je .if_2_else
            mov rax, 0
            mov rcx, rax
    xor rax, rax
    mov rax, rcx
            jmp func_rule110_ret
        jmp .if_2_end
    .if_2_else:
    .if_2_end:
    mov rax, [rbp-8]
    push rax
    mov rcx, 1
    pop rdx
    xor rax, rax
    cmp rdx, rcx
    sete al
    cmp rax, 0
    je .logic_7_false
    mov rax, [rbp-16]
    push rax
    mov rcx, 1
    pop rdx
    xor rax, rax
    cmp rdx, rcx
    sete al
    cmp rax, 0
    je .logic_7_false
    mov rax, 1
    jmp .logic_7_end
    .logic_7_false:
    mov rax, 0
    .logic_7_end:
    cmp rax, 0
    je .logic_6_false
    mov rax, [rbp-24]
    push rax
    mov rcx, 0
    pop rdx
    xor rax, rax
    cmp rdx, rcx
    sete al
    cmp rax, 0
    je .logic_6_false
    mov rax, 1
    jmp .logic_6_end
    .logic_6_false:
    mov rax, 0
    .logic_6_end:
    cmp rax, 0
    je .if_5_else
            mov rax, 1
            mov rcx, rax
    xor rax, rax
    mov rax, rcx
            jmp func_rule110_ret
        jmp .if_5_end
    .if_5_else:
    .if_5_end:
    mov rax, [rbp-8]
    push rax
    mov rcx, 1
    pop rdx
    xor rax, rax
    cmp rdx, rcx
    sete al
    cmp rax, 0
    je .logic_10_false
    mov rax, [rbp-16]
    push rax
    mov rcx, 0
    pop rdx
    xor rax, rax
    cmp rdx, rcx
    sete al
    cmp rax, 0
    je .logic_10_false
    mov rax, 1
    jmp .logic_10_end
    .logic_10_false:
    mov rax, 0
    .logic_10_end:
    cmp rax, 0
    je .logic_9_false
    mov rax, [rbp-24]
    push rax
    mov rcx, 1
    pop rdx
    xor rax, rax
    cmp rdx, rcx
    sete al
    cmp rax, 0
    je .logic_9_false
    mov rax, 1
    jmp .logic_9_end
    .logic_9_false:
    mov rax, 0
    .logic_9_end:
    cmp rax, 0
    je .if_8_else
            mov rax, 1
            mov rcx, rax
    xor rax, rax
    mov rax, rcx
            jmp func_rule110_ret
        jmp .if_8_end
    .if_8_else:
    .if_8_end:
    mov rax, [rbp-8]
    push rax
    mov rcx, 1
    pop rdx
    xor rax, rax
    cmp rdx, rcx
    sete al
    cmp rax, 0
    je .logic_13_false
    mov rax, [rbp-16]
    push rax
    mov rcx, 0
    pop rdx
    xor rax, rax
    cmp rdx, rcx
    sete al
    cmp rax, 0
    je .logic_13_false
    mov rax, 1
    jmp .logic_13_end
    .logic_13_false:
    mov rax, 0
    .logic_13_end:
    cmp rax, 0
    je .logic_12_false
    mov rax, [rbp-24]
    push rax
    mov rcx, 0
    pop rdx
    xor rax, rax
    cmp rdx, rcx
    sete al
    cmp rax, 0
    je .logic_12_false
    mov rax, 1
    jmp .logic_12_end
    .logic_12_false:
    mov rax, 0
    .logic_12_end:
    cmp rax, 0
    je .if_11_else
            mov rax, 0
            mov rcx, rax
    xor rax, rax
    mov rax, rcx
            jmp func_rule110_ret
        jmp .if_11_end
    .if_11_else:
    .if_11_end:
    mov rax, [rbp-8]
    push rax
    mov rcx, 0
    pop rdx
    xor rax, rax
    cmp rdx, rcx
    sete al
    cmp rax, 0
    je .logic_16_false
    mov rax, [rbp-16]
    push rax
    mov rcx, 1
    pop rdx
    xor rax, rax
    cmp rdx, rcx
    sete al
    cmp rax, 0
    je .logic_16_false
    mov rax, 1
    jmp .logic_16_end
    .logic_16_false:
    mov rax, 0
    .logic_16_end:
    cmp rax, 0
    je .logic_15_false
    mov rax, [rbp-24]
    push rax
    mov rcx, 1
    pop rdx
    xor rax, rax
    cmp rdx, rcx
    sete al
    cmp rax, 0
    je .logic_15_false
    mov rax, 1
    jmp .logic_15_end
    .logic_15_false:
    mov rax, 0
    .logic_15_end:
    cmp rax, 0
    je .if_14_else
            mov rax, 1
            mov rcx, rax
    xor rax, rax
    mov rax, rcx
            jmp func_rule110_ret
        jmp .if_14_end
    .if_14_else:
    .if_14_end:
    mov rax, [rbp-8]
    push rax
    mov rcx, 0
    pop rdx
    xor rax, rax
    cmp rdx, rcx
    sete al
    cmp rax, 0
    je .logic_19_false
    mov rax, [rbp-16]
    push rax
    mov rcx, 1
    pop rdx
    xor rax, rax
    cmp rdx, rcx
    sete al
    cmp rax, 0
    je .logic_19_false
    mov rax, 1
    jmp .logic_19_end
    .logic_19_false:
    mov rax, 0
    .logic_19_end:
    cmp rax, 0
    je .logic_18_false
    mov rax, [rbp-24]
    push rax
    mov rcx, 0
    pop rdx
    xor rax, rax
    cmp rdx, rcx
    sete al
    cmp rax, 0
    je .logic_18_false
    mov rax, 1
    jmp .logic_18_end
    .logic_18_false:
    mov rax, 0
    .logic_18_end:
    cmp rax, 0
    je .if_17_else
            mov rax, 1
            mov rcx, rax
    xor rax, rax
    mov rax, rcx
            jmp func_rule110_ret
        jmp .if_17_end
    .if_17_else:
    .if_17_end:
    mov rax, [rbp-8]
    push rax
    mov rcx, 0
    pop rdx
    xor rax, rax
    cmp rdx, rcx
    sete al
    cmp rax, 0
    je .logic_22_false
    mov rax, [rbp-16]
    push rax
    mov rcx, 0
    pop rdx
    xor rax, rax
    cmp rdx, rcx
    sete al
    cmp rax, 0
    je .logic_22_false
    mov rax, 1
    jmp .logic_22_end
    .logic_22_false:
    mov rax, 0
    .logic_22_end:
    cmp rax, 0
    je .logic_21_false
    mov rax, [rbp-24]
    push rax
    mov rcx, 1
    pop rdx
    xor rax, rax
    cmp rdx, rcx
    sete al
    cmp rax, 0
    je .logic_21_false
    mov rax, 1
    jmp .logic_21_end
    .logic_21_false:
    mov rax, 0
    .logic_21_end:
    cmp rax, 0
    je .if_20_else
            mov rax, 1
            mov rcx, rax
    xor rax, rax
    mov rax, rcx
            jmp func_rule110_ret
        jmp .if_20_end
    .if_20_else:
    .if_20_end:
    mov rax, [rbp-8]
    push rax
    mov rcx, 0
    pop rdx
    xor rax, rax
    cmp rdx, rcx
    sete al
    cmp rax, 0
    je .logic_25_false
    mov rax, [rbp-16]
    push rax
    mov rcx, 0
    pop rdx
    xor rax, rax
    cmp rdx, rcx
    sete al
    cmp rax, 0
    je .logic_25_false
    mov rax, 1
    jmp .logic_25_end
    .logic_25_false:
    mov rax, 0
    .logic_25_end:
    cmp rax, 0
    je .logic_24_false
    mov rax, [rbp-24]
    push rax
    mov rcx, 0
    pop rdx
    xor rax, rax
    cmp rdx, rcx
    sete al
    cmp rax, 0
    je .logic_24_false
    mov rax, 1
    jmp .logic_24_end
    .logic_24_false:
    mov rax, 0
    .logic_24_end:
    cmp rax, 0
    je .if_23_else
            mov rax, 0
            mov rcx, rax
    xor rax, rax
    mov rax, rcx
            jmp func_rule110_ret
        jmp .if_23_end
    .if_23_else:
    .if_23_end:
    mov rcx, rax
    xor rax, rax
    mov rax, rcx
func_rule110_ret:
    mov rsp, rbp
    pop rbp
    ret
func_rule110?frame = 32
    ; END func_rule110

func_computa_proxima_geracao:
    push rbp
    mov rbp, rsp
    sub rsp, func_computa_proxima_geracao?frame

    mov rax, rdi
    mov [rbp-8], rax
    mov rax, rsi
    mov [rbp-16], rax
    mov rax, rdx
    mov [rbp-24], rax
    mov rax, 0
    mov [rbp-32], rax
    mov rax, 0
    mov [rbp-40], rax
    mov rax, 0
    mov [rbp-48], rax
    mov rax, 0
    mov [rbp-56], rax
    .computa_proxima_geracao_while_1_cond:
        mov rax, [rbp-56]
        push rax
        mov rcx, [rbp-24]
        pop rdx
        xor rax, rax
        cmp rdx, rcx
        setl al
        cmp rax, 0
        je .computa_proxima_geracao_while_1_end
    .computa_proxima_geracao_while_1_body:
        mov rax, [rbp-56]
        push rax
        mov rcx, 1
        neg rcx
        pop rdx
        add rdx, rcx
        mov [rbp-32], rdx
        mov rax, [rbp-32]
        push rax
        mov rcx, 0
        pop rdx
        xor rax, rax
        cmp rdx, rcx
        setl al
        cmp rax, 0
        je .if_26_else
            mov rax, [rbp-24]
            push rax
            mov rcx, 1
            neg rcx
            pop rdx
            add rdx, rcx
            mov [rbp-32], rdx
            jmp .if_26_end
        .if_26_else:
        .if_26_end:
        mov rax, [rbp-56]
        mov [rbp-40], rax
        mov rax, [rbp-56]
        push rax
        mov rcx, 1
        pop rdx
        add rdx, rcx
        mov [rbp-48], rdx
        mov rax, [rbp-48]
        push rax
        mov rcx, [rbp-24]
        pop rdx
        xor rax, rax
        cmp rdx, rcx
        setge al
        cmp rax, 0
        je .if_27_else
            mov rax, 0
            mov [rbp-48], rax
            jmp .if_27_end
        .if_27_else:
        .if_27_end:
        mov rax, [rbp-16]
        push rax
        mov rdx, [rbp-56]
        imul rdx, 8
        pop rax
        add rax, rdx
        push rax
        mov rax, [rbp-8]
        push rax
        mov rdx, [rbp-32]
        imul rdx, 8
        pop rax
        add rax, rdx
        mov rcx, [rax]
        mov rax, rcx
        push rax

        mov rax, [rbp-8]
        push rax
        mov rdx, [rbp-40]
        imul rdx, 8
        pop rax
        add rax, rdx
        mov rcx, [rax]
        mov rax, rcx
        push rax

        mov rax, [rbp-8]
        push rax
        mov rdx, [rbp-48]
        imul rdx, 8
        pop rax
        add rax, rdx
        mov rcx, [rax]
        mov rax, rcx
        push rax

        pop rdx
        pop rsi
        pop rdi
        call func_rule110
        mov rdx, rax
        pop rax
        mov [rax], rdx
        mov rax, [rbp-56]
        push rax
        mov rcx, 1
        pop rdx
        add rdx, rcx
        mov [rbp-56], rdx
    jmp .computa_proxima_geracao_while_1_cond
    .computa_proxima_geracao_while_1_end:
    mov rcx, rax
    xor rax, rax
    mov rax, rcx
func_computa_proxima_geracao_ret:
    mov rsp, rbp
    pop rbp
    ret
func_computa_proxima_geracao?frame = 64
    ; END func_computa_proxima_geracao

pypt_main:
    push rbp
    mov rbp, rsp
    sub rsp, pypt_main?frame

    mov rax, 100
    mov [rbp-8], rax
    mov rax, 80
    mov [rbp-16], rax
    lea rax, [rbp-656]
    mov [rbp-664], rax
    lea rax, [rbp-1304]
    mov [rbp-1312], rax
    mov rax, [rbp-664]
    push rax

    mov rax, [rbp-16]
    push rax

    pop rsi
    pop rdi
    call func_inicializa
    mov rax, 0
    mov [rbp-1320], rax
    mov rax, 0
    mov [rbp-1328], rax
    .pypt_main_while_1_cond:
        mov rax, [rbp-1320]
        push rax
        mov rcx, [rbp-8]
        pop rdx
        xor rax, rax
        cmp rdx, rcx
        setl al
        cmp rax, 0
        je .pypt_main_while_1_end
    .pypt_main_while_1_body:
        mov rax, [rbp-664]
        push rax

        mov rax, [rbp-16]
        push rax

        pop rsi
        pop rdi
        call func_escreva_lista
        mov rax, [rbp-664]
        push rax

        mov rax, [rbp-1312]
        push rax

        mov rax, [rbp-16]
        push rax

        pop rdx
        pop rsi
        pop rdi
        call func_computa_proxima_geracao
        mov rax, [rbp-664]
        mov [rbp-1328], rax
        mov rax, [rbp-1312]
        mov [rbp-664], rax
        mov rax, [rbp-1328]
        mov [rbp-1312], rax
        mov rax, [rbp-1320]
        push rax
        mov rcx, 1
        pop rdx
        add rdx, rcx
        mov [rbp-1320], rdx
    jmp .pypt_main_while_1_cond
    .pypt_main_while_1_end:
    mov rax, 0
pypt_main_ret:
    mov rsp, rbp
    pop rbp
    ret
pypt_main?frame = 1328

; External funcs
extrn escreva

; Data section
section '.data'
    dat_0 db "#",0
    dat_1 db " ",0
    dat_2 db "",10,0

