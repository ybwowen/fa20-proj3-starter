addi t0, x0, 0
addi t1, x0, 1
beq  t0, t1, bad
addi s0, x0, 5
bne  t0, t1, taken
addi s0, x0, 99

bad:
addi a0, x0, -1

taken:
addi s1, s0, 2
jal  ra, func

after_func:
addi a0, s1, 3
jal  x0, done
addi a0, a0, 100

func:
addi t2, x0, 4
jalr x0, ra, 0
addi t2, t2, 100

done:
addi t0, a0, 0
