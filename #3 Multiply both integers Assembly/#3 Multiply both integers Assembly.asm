include Irvine32.inc 
.data

a dword 2
b dword 32 


.code
Main PROC

mov eax,a
mov ebx,b

mul b ;

call writeint 
call readint 



exit 
main ENDP
END main 