INCLUDE Irvine32.inc

.data 

data BYTE "Ibrahim",0

.code 
main PROC
       

mov eax, 0 
mov al,data   ;; It will print respective ASCII for I 
call WriteInt


mov al,data+1 ; It will print respective ASCII for b
call WriteInt


mov al,data+2 ; It will print respective ASCII for r
call WriteInt

mov al,data+3 ; It will print respective ASCII for a 
call WriteInt

mov al,data+4 ; It will print respective ASCII for h 
call WriteInt

mov al,data+5 ; It will print respective ASCII for i 
call WriteInt

mov al,data+6 ; It will print respective ASCII for m
call WriteInt

call readint


exit  
main ENDP 
end main
