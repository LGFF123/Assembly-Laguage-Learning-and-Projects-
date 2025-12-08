
comment !
DUP Operator
The DUP operator allocates storage for multiple data items, using a constant expression as a counter. It 
is particularly useful when allocating space for a string or array, and can be used with initialized or 
uninitialized data:
Syntax:
name BYTE 20 DUP(0)
An array with size of 20 bytes, initialized with 1 byte of 0 , 20 times.
Bytes 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 17 18 19 20
Value 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0 0
!

INCLUDE Irvine32.inc

.data 

.code 
main PROC
       

mov eax, 0 
mov al,data   ;; It will print respective ASCII for I 
call WriteInt


mov al,data+1 ; It will print respective ASCII for b
call WriteInt


call readint


exit  
main ENDP 
end main
