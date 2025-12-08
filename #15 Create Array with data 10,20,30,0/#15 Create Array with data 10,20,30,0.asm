INCLUDE Irvine32.inc

.data 

data BYTE 10,20,30,40   ;We are using byte instead of dword so removing garbadge from eax is required

.code 
main PROC
       

mov eax, 0
mov al,data
call WriteInt


mov al,data+1
call WriteInt


mov al,data+2
call WriteInt

mov al,data+3
call WriteInt

call readint


exit  
main ENDP 
end main
