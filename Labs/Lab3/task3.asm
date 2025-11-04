.data
A:  .word 4
B:  .word 6

.text

# ===========================
# Function: compute(a, b)
# returns (a + b) * 2
# ===========================
compute:
    #Callee-save step
    addi $sp, $sp, -8       # Make space on the stack for $ra and $s0
    sw   $ra, 4($sp)        # Save return address
    sw   $s0, 0($sp)        # Save callee-saved register

    #Function body
    add  $s0, $a0, $a1      # s0 = a + b
    sll  $v0, $s0, 1        # v0 = s0 * 2

    #Callee-restore step
    lw   $s0, 0($sp)
    lw   $ra, 4($sp)
    addi $sp, $sp, 8

    jr   $ra


# ===========================
# main function (caller)
# ===========================
main:
    lw   $t0, A
    lw   $t1, B
    li   $s0, 99            # Caller’s $s0 should be preserved

    # ----- Caller-save step -----
    addi $sp, $sp, -4
    sw   $s0, 0($sp)        # Save $s0 before calling compute

    move $a0, $t0
    move $a1, $t1
    jal  compute

    move $t3, $v0

    # ----- Caller-restore step -----
    lw   $s0, 0($sp)        # Restore $s0 after call
    addi $sp, $sp, 4

    jr $ra
