include Irvine32.inc 
.data

a dword 2
b dword 32 


.code
main PROC

mov eax,a
mov ebx,b

mul ebx ;

call writeint 
call readint 



exit 
main ENDP
END main 
