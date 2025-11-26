include Irvine32.inc
.data

f dword ?
.code 

main PROC 

mov eax,5    ; Moves the digit 5 to the register 
sub eax,4    ; Subtract the value 4 from the value stored in the Register 

mov c,4 
mul f

call writeint  ; Print the value
call readint 

exit 
main ENDP
END main