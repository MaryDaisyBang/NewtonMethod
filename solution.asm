BITS 64 
;extern double solution(double *a,int size, double x); 
 
; функция ищет корень методом Ньютона 
; входные данные: 
; rcx - адрес массива коэффициентов 
; rdx - количество коэффициентов 
; xmm2 - начальное приближение x0 
; выходные данные: 
; xmm0 - найденный корень 
; xmm0 = inf если решение не найдено 
 
section .rodata 
    align 16 
 
section .data 
    ; точность вычислений 
    eps dq 1e-15 
 
    ; значение бесконечности при ошибке 
    inf dq 0x7FF0000000000000 
 
    ; максимальное число итераций 
    maxIter dq 100 
 
    ; маска модуля числа 
    abs_mask dq 0x7fffffffffffffff 
 
    ; формат вывода 
    format_power db '%d', 10, 0 
 
section .text 
    global solution 
    extern function, derivative, printf 
 
solution: 
    sub rsp, 40 
 
    ; сохраняем регистры 
    mov [rsp+32], rsi 
    mov [rsp+24], r13 
    mov [rsp+16], r12 
    movsd [rsp+8], xmm6 
    movsd [rsp], xmm7 
 
    ; r12 - адрес коэффициентов 
    mov r12, rcx 
 
    ; r13 - размер массива 
    mov r13, rdx 
 
    ; xmm7 - текущее приближение x 
    movsd xmm7, xmm2 
 
    ; xmm6 - прошлое значение x 
    xorps xmm6, xmm6 
 
    ; rsi - счетчик итераций 
    mov rsi, 0 
 
loop: 
    ; сохраняем текущее x 
    movsd xmm6, xmm7 
 
    ; если превышено число итераций 
    cmp rsi, [rel maxIter] 
    jge fail 
 
    ; следующая итерация 
    inc rsi 
 
    ; вызываем derivative(a,size,x) 
    mov rcx, r12 
    mov rdx, r13 
    movsd xmm2, xmm6 
 
    sub rsp, 32 
    call derivative 
    add rsp, 32 
 
    ; xmm0 = f'(x) 
 
    ; берем модуль производной 
    movsd xmm3, xmm0 
    vmovdqu xmm1, [rel abs_mask] 
    andpd xmm3, xmm1 
 
    ; если |f'(x)| <= eps 
    movsd xmm1, [rel eps] 
    comisd xmm3, xmm1 
    jbe fail 
 
    ; xmm7 = f'(x) 
    movsd xmm7, xmm0 
 
    ; вызываем function(a,size,x) 
    mov rcx, r12 
    mov rdx, r13 
    movsd xmm2, xmm6 
 
    sub rsp, 32 
    call function 
    add rsp, 32 
 
    ; xmm0 = f(x) 
 
    ; f(x) / f'(x) 
    divsd xmm0, xmm7 
 
    ; новое x = старое x - шаг Ньютона 
    movsd xmm7, xmm6 
    subsd xmm7, xmm0 
 
    ; проверяем величину шага 
    movsd xmm3, xmm0 
    vmovdqu xmm1, [rel abs_mask] 
    andpd xmm3, xmm1 
 
    movsd xmm1, [rel eps] 
    comisd xmm3, xmm1 
 
    ; если шаг большой, продолжаем 
    ja loop 
 
    ; дополнительно проверяем f(x_new) 
 
    mov rcx, r12 
    mov rdx, r13 
    movsd xmm2, xmm7 
 
    sub rsp, 32 
    call function 
    add rsp, 32 
 
    ; берем модуль значения функции 
    movsd xmm3, xmm0 
    vmovdqu xmm1, [rel abs_mask] 
    andpd xmm3, xmm1 
 
    movsd xmm1, [rel eps] 
    comisd xmm3, xmm1 
 
    ; если |f(x)| > eps продолжаем 
    ja loop 
 
    ; успех 
    jmp sucsess 
 
fail: 
    ; вернуть бесконечность 
    movsd xmm0, [rel inf] 
 
    ; восстановить регистры 
    mov rsi, [rsp+32] 
    mov r13, [rsp+24] 
    mov r12, [rsp+16] 
    movsd xmm6, [rsp+8] 
    movsd xmm7, [rsp] 
 
    add rsp, 40 
    ret 
 
sucsess: 
    ; вернуть найденный корень 
    movsd xmm0, xmm7 
 
    ; восстановить регистры 
    mov rsi, [rsp+32] 
    mov r13, [rsp+24] 
    mov r12, [rsp+16] 
    movsd xmm6, [rsp+8] 
    movsd xmm7, [rsp] 
 
    add rsp, 40 
    ret