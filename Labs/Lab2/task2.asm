.data
    promptN:    .asciiz "Enter the number of integers (n): "
    promptInt:  .asciiz "Enter an integer: "
    resultMsg:  .asciiz "The average is: "
    newline:    .asciiz "\n"

.text
.globl main

main:
    li $v0, 4
    la $a0, promptN
    syscall

    li $v0, 5
    syscall
    move $s1, $v0
    
    blez $s1, exit

    li $s0, 0
    li $t0, 0

loop:
    beq $t0, $s1, calculate_avg

    li $v0, 4
    la $a0, promptInt
    syscall

    li $v0, 5
    syscall
    
    add $s0, $s0, $v0

    addi $t0, $t0, 1
    j loop

calculate_avg:
    div $s0, $s1
    mflo $t1

    li $v0, 4
    la $a0, resultMsg
    syscall

    li $v0, 1
    move $a0, $t1
    syscall

    li $v0, 4
    la $a0, newline
    syscall

exit:
    li $v0, 10
    syscall