        .data
prime_msg:      .asciiz "This is a prime number\n"
not_prime_msg:  .asciiz "This is not a prime number\n"

        .text
        li   $v0, 5
        syscall
        
        move $t0, $v0       # $t0 = N

        li   $t1, 2	# $t1 = i
        blt  $t0, $t1, print_not_prime

check_loop:
        beq  $t1, $t0, print_prime  # if i == N

        div  $t0, $t1
        mfhi $t2                # $t2 = remainder

        beq  $t2, $zero, print_not_prime  # if remainder == 0
        

        addi $t1, $t1, 1       # i++
        j    check_loop

print_prime:
        li   $v0, 4
        la   $a0, prime_msg
        syscall
        j end

print_not_prime:
        li   $v0, 4
        la   $a0, not_prime_msg
        syscall
        
end: