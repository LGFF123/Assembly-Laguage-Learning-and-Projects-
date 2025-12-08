INCLUDE Irvine32.inc

.code 

main PROC

mov eax ,1
call writeint

mov eax,4
call writeint

mov eax ,7
call writeint

mov eax ,10
call writeint


mov eax ,13
call writeint

mov eax ,16
call writeint



exit  
main ENDP 
end main
