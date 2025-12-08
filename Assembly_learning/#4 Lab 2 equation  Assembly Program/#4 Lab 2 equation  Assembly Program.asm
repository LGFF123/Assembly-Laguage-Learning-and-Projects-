Include Irvine32.inc 
.data

output DWORD ?
output2 DWORD ?

.code

main PROC
mov eax,10
mov ebx,9

mul ebx
add eax,5
mov output,eax

mov eax,5
add eax,6
sub eax ,-1

mov output2,eax

mov eax,output

div output2

call writeint ;Show output on the console 
call readint 

exit 
main ENDP
END main 