    .data
    arr:    .space 400

    .text
        li      $v0, 5       # syscall: read integer
        syscall
        move    $t0, $v0     # t0 = n

        li      $t1, 0       # t1 = i
inputs:
        bge     $t1, $t0, sort   # if i >= n, go sort
        li      $v0, 5       # syscall: read integer
        syscall
        sll     $t2, $t1, 2   # t2 = t1 * 4
        la      $t3, arr      # t3 = base address of arr
        add     $t3, $t3, $t2 # t3 = address of arr[i]
        sw      $v0, 0($t3)   # store word
        addi    $t1, $t1, 1   # i = i + 1
        j       inputs

sort:
        move    $a0, $t0      # a0 = n
        la      $a1, arr      # a1 = address of arr
        addi    $s0, $a0, -1  # s0 = n - 1

next:
        blez    $s0, print    # if s0 <= 0, done sorting
        li      $s1, 0        # s1 = i

swapping:
        slt     $t6, $s1, $s0   # set t6 = (i < n-1)
        beqz    $t6, sorted     # if i >= n-1, end inner loop
        sll     $t1, $s1, 2
        add     $t2, $a1, $t1   # t2 = address of arr[i]
        addi    $t3, $t2, 4     # t3 = address of arr[i+1]
        lw      $t4, 0($t2)     # t4 = arr[i]
        lw      $t5, 0($t3)     # t5 = arr[i+1]
        ble     $t4, $t5, no_swap  # if arr[i] <= arr[i+1], skip swap
        #sw      $t5, 0($t2)     # swap arr[i] and arr[i+1]	BX
        #sw      $t4, 0($t3)					#BX
        move    $a2, $t2        # a2 = address of arr[i]
        move    $a3, $t3        # a3 = address of arr[i+1]
        jal     swap
no_swap:
        addi    $s1, $s1, 1     # i = i + 1
        j       swapping

sorted:
        addi    $s0, $s0, -1   # n-1 = n-1 - 1
        j       next

print:
        li      $t1, 0        # t1 = i = 0
print_loop:
        bge     $t1, $t0, exit  # if i >= n, exit
        sll     $t2, $t1, 2
        la      $t3, arr
        add     $t3, $t3, $t2
        lw      $a0, 0($t3)   # a0 = arr[i]
        li      $v0, 1        # syscall: print integer
        syscall
        li      $v0, 11       # syscall: print character
        li      $a0, 32       # space
        syscall
        addi    $t1, $t1, 1   # i = i + 1
        j       print_loop

exit:
        li      $v0, 10       # syscall: exit
        syscall
        
swap:
    lw      $t7, 0($a2)     # t7 = *a2
    lw      $t8, 0($a3)     # t8 = *a3
    sw      $t8, 0($a2)     # *a2 = t8
    sw      $t7, 0($a3)     # *a3 = t7
    jr      $ra             # return