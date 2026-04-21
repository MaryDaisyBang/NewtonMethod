BITS 64 
;extern double derivative(double *a,int size, double x); 
 
; функция вычисляет производную многочлена в точке x 
; входные данные: 
; rcx - адрес массива коэффициентов 
; rdx - количество коэффициентов 
; xmm2 - x 
; выходные данные: 
; xmm0 - значение производной 
 
section .text 
    global derivative 
    extern pow 
 
derivative: 
    sub rsp, 40 
 
    ; сохраняем регистры 
    mov [rsp+32], rsi 
    mov [rsp+24], r13 
    mov [rsp+16], r12 
    movsd [rsp+8], xmm6 
    movsd [rsp], xmm7 
 
    xorps xmm0, xmm0 
 
    ; rsi - индекс степени 
    xor rsi, rsi 
    mov rsi, 0 
 
    ; r13 - указатель на второй коэффициент 
    ; первый коэффициент производная убирает 
    mov r13, rcx 
    add r13, 8 
 
    ; r12 - число проходов 
    mov r12, rdx 
    dec r12 
 
    ; xmm6 - сумма результата 
    xorps xmm6, xmm6 
 
    sub rsp, 32 
 
loop: 
    ; xmm0 = x 
    movsd xmm0, xmm2 
 
    ; xmm1 = текущая степень 
    cvtsi2sd xmm1, rsi 
 
    call pow 
    mulsd xmm0, [r13] 
    inc rsi 
 
    ; xmm1 = i + 1 
    cvtsi2sd xmm1, rsi 
 
    mulsd xmm0, xmm1 
 
    addsd xmm6, xmm0 
    add r13, 8 
 
    ; если не дошли до конца массива 
    cmp rsi, r12 
    jne loop 
 
    add rsp, 32 
 
end: 
    ; xmm0 = итоговое значение производной 
    movsd xmm0, xmm6 
 
    ; восстанавливаем регистры 
    mov rsi, [rsp+32] 
    mov r13, [rsp+24] 
    mov r12, [rsp+16] 
    movsd xmm6, [rsp+8] 
    movsd xmm7, [rsp] 
 
    add rsp, 40 
    ret