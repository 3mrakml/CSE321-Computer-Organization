.data
    prompt1:    .asciiz "Enter integer 1: "
    prompt2:    .asciiz "Enter integer 2: "
    prompt3:    .asciiz "Enter integer 3: "
    prompt4:    .asciiz "Enter integer 4: "
    resultMsg:  .asciiz "The average is: "
    newline:    .asciiz "\n"

.text
.globl main

main:
    li $s0, 0

    li $v0, 4
    la $a0, prompt1
    syscall

    li $v0, 5
    syscall
    add $s0, $s0, $v0

    li $v0, 4
    la $a0, prompt2
    syscall

    li $v0, 5
    syscall
    add $s0, $s0, $v0

    li $v0, 4
    la $a0, prompt3
    syscall

    li $v0, 5
    syscall
    add $s0, $s0, $v0

    li $v0, 4
    la $a0, prompt4
    syscall

    li $v0, 5
    syscall
    add $s0, $s0, $v0

    div $s0, $s0, 4

    li $v0, 4
    la $a0, resultMsg
    syscall

    li $v0, 1
    move $a0, $s0
    syscall

    li $v0, 4
    la $a0, newline
    syscall

    li $v0, 10
    syscall