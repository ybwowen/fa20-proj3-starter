addi t0, x0, -1
addi t1, x0, 2
mulh t2, t0, t1
mulhu s0, t0, t1
lui  t1, 0x80000
mulh s1, t1, t0
mulhu a0, t1, t0
mul  t0, t1, t0
