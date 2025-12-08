INCLUDE Irvine32.inc

.data 

name byte "Ibrahim",0
name2 byte "Ibrahim",0ah,0dh,0
.code 
main PROC
       
mov eax,sizeof name ; output will be 8 because ,0 also counts 

call writeint


mov eax,sizeof name2; output will be 10 
call writeint 
call readint 

exit  
main ENDP 
end main
