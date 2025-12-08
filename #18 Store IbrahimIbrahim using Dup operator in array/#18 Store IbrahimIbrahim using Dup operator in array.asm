INCLUDE Irvine32.inc

.data 



data byte 2 DUP ("Ibrahim")

;stores IbrahimIbrahim
; Bytes 1 2 3 4 5 6 7 8 9 10 11 12 13 14 
; Value I b r a h i m I b r   a  h  i  m

.code 
main PROC
       
mov eax,sizeof data
call writeint ; The output will be 14 
call readint


exit  
main ENDP 
end main
