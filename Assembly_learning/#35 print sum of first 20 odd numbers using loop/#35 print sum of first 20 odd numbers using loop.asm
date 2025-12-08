

INCLUDE Irvine32.inc

.data 
ms byte "The sum  is =",0ah,0dh,0

sum dword 0

.code 
main PROC

mov eax,1 
mov ecx,10

print_loop:

  add sum,eax
  add eax,2 
  
  loop print_loop
 

mov edx,offset ms ;
call writestring 

mov eax,sum
call writeint 

 exit

main endp
end main
