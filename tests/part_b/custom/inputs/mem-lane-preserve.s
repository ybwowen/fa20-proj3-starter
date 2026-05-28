addi sp, x0, 160
addi t0, x0, -1
sw   t0, 0(sp)

addi t1, x0, 0
sb   t1, 2(sp)
addi t1, x0, 127
sb   t1, 0(sp)
addi t1, x0, -128
sb   t1, 3(sp)

lw   t2, 0(sp)
lh   s0, 2(sp)
lb   s1, 3(sp)

sw   t0, 8(sp)
addi t1, x0, 0
sh   t1, 10(sp)
lw   a0, 8(sp)
