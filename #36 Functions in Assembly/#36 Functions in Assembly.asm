

INCLUDE Irvine32.inc

.data 

a dword ? 
b dword ? 

.code 

Add_two_variable PROC    ; Writting PROC  is must and before PROC we write the name of function 

mov eax,a   ; Moves a to eax 
add eax,b   ; Add b in eax 

ret 
Add_two_variable ENDP

main PROC

mov a,10 
mov b,20  

call Add_two_variable  ; Calling the function 
call writeint 
call readint 

 exit

main endp
end main
