addi t0, x0, -1
addi t1, x0, 1
addi s0, x0, 0

blt  t0, t1, signed_lt
addi s0, s0, 100

signed_lt:
addi s0, s0, 1
bltu t0, t1, unsigned_lt_bad
addi s0, s0, 2
bgeu t0, t1, unsigned_ge
addi s0, s0, 100

unsigned_ge:
addi s1, x0, 0
bge  t0, t1, signed_ge_bad
addi s1, s1, 4
beq  t0, t0, equal_ok
addi s1, s1, 100

equal_ok:
bne  t0, t0, not_equal_bad
addi a0, s0, 0
addi t2, s1, 0
beq  x0, x0, done

unsigned_lt_bad:
addi a0, x0, -1
beq x0, x0, done

signed_ge_bad:
addi a0, x0, -2
beq x0, x0, done

not_equal_bad:
addi a0, x0, -3

done:
addi t1, a0, 0
