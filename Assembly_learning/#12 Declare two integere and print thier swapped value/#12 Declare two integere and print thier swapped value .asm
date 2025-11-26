INCLUDE Irvine32.inc
.data 

n1 dword ?
n2 dword ?
n3 dword ? 

m1 byte "Enter first number: ",0ah,0dh,0
m2 byte "Enter second number: ",0ah,0dh,0
m3 byte "After swapping n1 is : ",0ah,0dh,0
m4 byte "After swapping n2 is : ",0ah,0dh,0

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

; ----- Now swapping values ----- hehehe 

mov eax,n1  ; now n1 is in eax
mov ebx,n2   ; now ebx has n2 
mov n2 ,eax ; now n2 has eax which was n1 
mov n1 ,ebx; now n1 has ebx which had n2 
; now printing values 

mov edx, offset m3
mov eax,n1 ; which contain n2 
call writestring 
call writeint 

mov edx,offset m4 
mov eax,n2 ; which contain n1 
call writestring 
call writeint 


exit  
main ENDP 
end main
