

INCLUDE Irvine32.inc

.data 

.code 
main PROC

mov ecx ,9  ; It is the numnber of times the loop will run ,It  start from zero 
mov eax,1 

L1:
  
  call writeint 
  add eax,1
  loop L1





main endp
end main
