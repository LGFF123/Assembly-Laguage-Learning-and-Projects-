

INCLUDE Irvine32.inc

.data 

number dword ? 

ms byte "Please enter the number you want to check " ,0ah,0dh,0
ms2 byte "The given number is positive " ,0ah,0dh,0
ms3 byte "The given number is negative ",0ah,0dh,0
ms4 byte "The given number is zero " ,0ah,0dh,0 

.code 
main PROC

mov edx, offset ms
call writestring 
call readint 

mov number,eax

cmp eax,0 

jg L1
je L2
jl L3 

L1 : 
   mov edx,offset ms2 
   call writestring 
   exit 

L2 : 
    mov edx,offset ms4
    call writestring 
    exit 

L3 : 
   mov edx,offset ms3 
   call writestring 
   exit 


main endp
end main
