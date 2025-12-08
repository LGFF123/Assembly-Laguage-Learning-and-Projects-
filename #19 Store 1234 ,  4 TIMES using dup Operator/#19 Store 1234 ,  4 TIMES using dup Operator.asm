INCLUDE Irvine32.inc

.data 

data BYTE "Ibrahim",0

data byte 4 DUP (1,2,3,4)

;stores IbrahimIbrahim
; Bytes 1 2 3 4 5 6 7 8 9 10 11 12 13 14 15 16 
; Value 1 2 3 4 1 2 3 4 1 2  3  4  1  2  3  4 
 
.code 
main PROC
       


call readint


exit  
main ENDP 
end main
