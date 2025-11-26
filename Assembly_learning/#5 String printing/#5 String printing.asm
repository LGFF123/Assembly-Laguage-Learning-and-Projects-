Include Irvine32.inc

.data

string BYTE "Hello to this brutal world ",0

.code
main PROC 

mov edx,offset string 

call writestring 
call readint 
exit 
main ENDP
end main 