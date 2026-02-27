.data
# y = ax^3 + bx^2 + cx + d
a:  .word 1
b:  .word 2
c:  .word 3
d:  .word 4
x:  .word 2 

.text
main:
    lw $t0, a
    lw $t1, b
    lw $t2, c
    lw $t3, d
    lw $t4, x

    mul $t5, $t4, $t4
    mul $t6, $t5, $t4
    mul $t7, $t0, $t6
    mul $t8, $t1, $t5
    mul $t9, $t2, $t4

    add $s0, $t7, $t8
    add $s0, $s0, $t9
    add $s0, $s0, $t3

    li $v0, 1
    move $a0, $s0
    syscall

