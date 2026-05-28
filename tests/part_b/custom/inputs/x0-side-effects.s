addi sp, x0, 224
addi t0, x0, 7
sw   t0, 0(sp)
lw   x0, 0(sp)
add  x0, t0, t0

jal  x0, skip
addi t0, x0, 99

skip:
addi t1, x0, 0
beq  x0, t1, ok
addi a0, x0, -1

ok:
addi t2, x0, 3
add  a0, t2, x0
