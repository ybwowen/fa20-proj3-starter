addi t0, x0, 1
jal  ra, get_base
addi t0, t0, 100

target:
addi s0, t0, 5
jal  x0, done
addi s0, s0, 100

get_base:
jalr t2, ra, 4
addi t1, t1, 100

done:
addi a0, s0, 0
