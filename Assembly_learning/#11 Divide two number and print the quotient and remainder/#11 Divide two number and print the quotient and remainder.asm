INCLUDE Irvine32.inc
.data 

n1 dword ? 
n2 dword ? 
remainder dword ? 

m1 byte "Enter first number: ",0ah,0dh,0
m2 byte "Enter second number: ",0ah,0dh,0
m3 byte "The quotient is: ",0ah,0dh,0
m4 byte "The remainder is: ",0ah,0dh,0

.code
main PROC 

; ---- Input first number ----
mov edx, offset m1
call writestring 
call readint
mov n1, eax   ; store first number

; ---- Input second number ----
mov edx, offset m2
call writestring 
call readint
mov n2, eax   ; store second number

; ---- Division ----
mov eax, n1   ; dividend (number to divide)
mov ebx, n2   ; divisor
mov edx, 0    ; clear edx before div
div ebx        ; EAX = quotient, EDX = remainder

mov remainder, edx   ; save remainder

; ---- Print quotient ----
mov edx, offset m3
call writestring
call writeint        ; prints quotient from EAX

; ---- Print remainder ----
mov eax, remainder
mov edx, offset m4
call writestring
call writeint        ; prints remainder

exit  
main ENDP 
end main
