INCLUDE Irvine32.inc
.data
ma byte "please enter value of a ",0ah,0dh,0
mb byte "please enter value of b ",0ah,0dh,0 

ms byte "A is bigger than B " ,0ah,0dh,0
ms2 byte "B is bigger than B" ,0ah,0dh,0
ms3 byte "A and B are equal ",0ah,0dh,0

a dword ? 
b dword ? 
.code

check PROC

mov eax,a

cmp eax,b 

JG greater 
JL lessb
JE equal_ab

greater:
  mov edx ,offset ms
  call writestring 
  jmp endprog


lessb:
  mov edx ,offset ms2
  call writestring 
  jmp endprog


equal_ab:
  mov edx ,offset ms3
  call writestring 
  jmp endprog



endprog :
 ret 

check ENDP

main PROC


mov edx,offset ma 
call writestring 
call readint 
mov a,eax


mov edx,offset mb
call writestring 
call readint 
mov b,eax

call check

exit 
main ENDP

END main
