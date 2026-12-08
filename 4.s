        AREA    Change, CODE, READONLY
        ENTRY

start   LDR     r0, =1886
        LDR     r1, =coins
        LDR     r2, =result
        MOV     r3, #7

next    LDR     r4, [r1], #4
        MOV     r5, #0

count   CMP     r0, r4
        BLO     save
        SUB     r0, r0, r4
        ADD     r5, r5, #1
        B       count

save    STR     r5, [r2], #4
        SUBS    r3, r3, #1
        BNE     next

stop    B       stop

coins   DCD     1000, 500, 100, 50, 10, 5, 1

        AREA    MyData, DATA, READWRITE
result  SPACE   28

        END