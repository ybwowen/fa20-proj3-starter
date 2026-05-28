addi t0, x0, 2047
addi t1, x0, -2048
addi t2, t0, 1

slti s0, t1, -2047
slti s1, t0, 2047
andi t2, t1, 2047
xori a0, t1, -1
ori  a0, a0, -2048
