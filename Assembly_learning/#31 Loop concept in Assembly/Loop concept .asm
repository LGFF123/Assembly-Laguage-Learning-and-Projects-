

INCLUDE Irvine32.inc

.data 

a dword 3

.code 
main PROC


mov eax,3 
mov ecx ,5   ; It is the numnber of times the loop will run ,It  start from zero 


L1:
  mul a 
  loop L1

  call writeint 
  call readint 




main endp
end main
