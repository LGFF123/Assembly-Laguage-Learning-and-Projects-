INCLUDE Irvine32.inc

.data

a dword ?
b dword ?
l dword ? 
d dword ?

M1 BYTE "Enter value of a",0ah,0dh,0
M2 BYTE "Enter value of b",0ah,0dh,0
M3 BYTE "Enter value of c",0ah,0dh,0
M4 BYTE "Enter value of d",0ah,0dh,0
M5 BYTE "The result is ",0ah,0dh,0
.code 

main PROC 
mov edx,offset M1 
call writestring 
call readint 

mov a,eax

mov edx,offset M2
call writestring 
call readint 

mov b,eax
mov edx,offset M3
call writestring 
call readint 

mov l,eax
mov edx,offset M4 
call writestring 
call readint 

mov d,eax

mov eax,a  ;for 1st equation 
add eax,b
mov a,eax


mov l,eax ; one solved

mul d
mov ebx,a
mov edx,0
div ebx


mov edx,offset M5

call writestring 

call writeint 





exit   
  main ENDP
END main
