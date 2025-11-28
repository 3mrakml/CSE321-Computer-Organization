.data
    prompt:     .asciiz "Enter a number (1-3): "
    msg1:       .asciiz "Case 1 executed\n"
    msg2:       .asciiz "Case 2 executed\n"
    msg3:       .asciiz "Case 3 executed\n"
    msgDef:     .asciiz "Default case executed\n"

.text
.globl main

main:
    li $v0, 4
    la $a0, prompt
    syscall

    li $v0, 5
    syscall
    move $t0, $v0

    li $t1, 1
    li $t2, 2
    li $t3, 3

    beq $t0, $t1, case1
    beq $t0, $t2, case2
    beq $t0, $t3, case3
    j default

case1:
    li $v0, 4
    la $a0, msg1
    syscall
    j end_switch

case2:
    li $v0, 4
    la $a0, msg2
    syscall
    j end_switch

case3:
    li $v0, 4
    la $a0, msg3
    syscall
    j end_switch

default:
    li $v0, 4
    la $a0, msgDef
    syscall

end_switch:
    li $v0, 10
    syscall