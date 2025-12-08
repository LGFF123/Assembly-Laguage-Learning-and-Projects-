

INCLUDE Irvine32.inc

.data 

a dword ?
b dword ? 

ms byte "Please enter value of a ",0ah,0dh,0
ms2 byte  "Please enter value of b ", 0ah,0dh,0
ms3 byte "The given number a is  a square root of b  " ,0ah,0dh,0
ms4 byte "The given number a is not a square root of b ",0ah,0dh,0


.code 
main PROC

mov edx,offset ms
call writestring 
call readint 

mov a,eax   ; now a has value of a given by user 
;Let a=5


mov edx,offset ms2
call writestring 
call readint 

mov b,eax   ; now b has value of b given by user 
;Let b =25 


mov eax,a ; Now eax has value of a 

mul a ; Now eax has 25 

cmp eax,b ;Compare 25 with 25 

JE is_Square 
JNE is_Not_Sqaure

is_Square : 
  mov edx, offset ms3 
  call writestring 
  jmp end_program

is_Not_Square :
  mov edx,offset ms4 
  call writestring 
  jmp end_program


end_program:
  exit 

main endp
end main 




exit  
main ENDP 
end main
