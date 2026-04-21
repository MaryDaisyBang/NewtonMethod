BITS 64 
;extern double function(double *a,int size, double x); 
 
; функция вычисляет значение многочлена в точке x 
; входные данные: 
; rcx - адрес массива коэффициентов 
; rdx - количество коэффициентов 
; xmm2 - x 
; выходные данные: 
; xmm0 - значение функции 
 
section .data 
    format_power db '%d', 10, 0 
 
section .text 
    global function 
    extern pow 
 
function: 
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
 
    ; r13 - указатель на массив коэффициентов 
    mov r13, rcx 
 
    ; r12 - количество коэффициентов 
    xor r12, r12 
    mov r12, rdx 
 
    ; xmm6 - сумма результата 
    xorps xmm6, xmm6 
 
    ; xmm7 - сохраняем x 
    xorps xmm7, xmm7 
    movsd xmm7, xmm2 
 
    sub rsp, 32 
 
loop: 
 
    ; xmm0 = x 
    movsd xmm0, xmm7 
 
    ; xmm1 = текущая степень 
    cvtsi2sd xmm1, rsi 
 
    call pow 
    mulsd xmm0, [r13] 
    addsd xmm6, xmm0 
 
    ; следующий коэффициент 
    add r13, 8 
 
    ; следующая степень 
    add rsi, 1 
 
    ; пока не дошли до конца массива 
    cmp rsi, r12 
    jne loop 
 
    add rsp, 32 
 
end: 
    ; xmm0 = итоговое значение функции 
    movsd xmm0, xmm6 
 
    ; восстанавливаем регистры 
    mov rsi, [rsp+32] 
    mov r13, [rsp+24] 
    mov r12, [rsp+16] 
    movsd xmm6, [rsp+8] 
    movsd xmm7, [rsp] 
 
    add rsp, 40 
    ret