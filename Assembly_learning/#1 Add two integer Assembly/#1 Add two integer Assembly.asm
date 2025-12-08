include Irvine32.inc
.data
a dword 0
b dword 0

.code 

main PROC 

mov eax,5    ; Moves the digit 5 to the register 
add eax,3


call writeint  ; Print the value
call readint 

exit 
main ENDP
END main