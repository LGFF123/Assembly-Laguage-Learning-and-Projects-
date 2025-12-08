

INCLUDE Irvine32.inc

.data 
ms byte"The numbers are " ,0ah,0dh,0
ms2 byte "Thier sum  is = ",0ah,0dh,0


num1 dword 1
num2 dword 2
num3 dword 3
num4 dword 4
num5 dword 5


sum dword ?

.code 
main PROC

mov edx,offset ms ; PRINT FIRST LINE 
call writestring 

mov eax,num1   ;PRINT 1 
call writeint 

mov eax,num2  ; PRINT 2  
call writeint 

mov eax,num3  ; PRINT 3
call writeint 

mov eax,num4 ; PRINT 4 
call writeint 

mov eax,num5 ;PRINT 5 
call writeint 

mov ecx,5
mov eax,1
print_loop:
  
  add sum,eax
  add eax,1 ;add one in eax 
  
  
  loop print_loop
  mov edx,offset ms2 
  call writestring 
  mov eax,sum
  call writeint 

  exit

main endp
end main
