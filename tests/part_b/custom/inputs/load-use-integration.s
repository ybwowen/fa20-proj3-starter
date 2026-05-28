addi sp, x0, 192
addi t0, x0, 9
sw   t0, 0(sp)
lw   t1, 0(sp)
addi t2, t1, 3

beq  t2, t1, bad
slli s0, t2, 2
sw   s0, 4(sp)
lw   s1, 4(sp)
add  a0, s1, t2
jal  x0, done

bad:
addi a0, x0, -1

done:
addi t0, a0, 0
