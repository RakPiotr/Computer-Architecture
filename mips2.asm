    .data
msg: .asciiz "overflow"

      .text
    li   $v0, 5
    syscall
    move $t0, $v0
    li   $t1, 1

    #blez $t0, end
loop:
    multu $t1, $t0
    mfhi  $t2
    bnez  $t2, overflow
    mflo  $t1

    addi  $t0, $t0, -1
    bgtz  $t0, loop
    
    li   $v0, 1
    move $a0, $t1
    syscall
    j end
    
overflow:
    li   $v0, 4
    la   $a0, msg
    syscall

end:
    li   $v0, 10
    syscall
