addi sp, x0, 128
addi t0, x0, 127
sb   t0, 0(sp)
addi t0, x0, -128
sb   t0, 1(sp)
addi t0, x0, -1
sb   t0, 2(sp)
addi t0, x0, 1
sb   t0, 3(sp)
lw   t1, 0(sp)
lb   t2, 1(sp)
lh   s0, 0(sp)
lh   s1, 2(sp)
sh   t0, 4(sp)
lh   a0, 4(sp)
