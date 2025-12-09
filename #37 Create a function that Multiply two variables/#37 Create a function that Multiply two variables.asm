

INCLUDE Irvine32.inc

.data 

a dword ? 
b dword ? 

.code 

Multiply_two_variable PROC    ; Writting PROC  is must and before PROC we write the name of function 

mov eax,a   ; Moves a to eax 
mul b ; Add b in eax 

ret 
Multiply_two_variable ENDP

main PROC

mov a,10 
mov b,20  

call Multiply_two_variable ; Calling the function 
call writeint 
call readint 

 exit

main endp
end main
