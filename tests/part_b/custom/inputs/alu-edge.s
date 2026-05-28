addi t0, x0, -8        # t0 = 0xfffffff8
addi t1, x0, 3         # t1 = 3

add  t2, t0, t1        # t2 = -5
sub  s0, t1, t0        # s0 = 11
slt  s1, t0, t1        # signed: -8 < 3 => 1
xor  a0, t0, t1        # a0 = 0xfffffffb

slli t1, t1, 4         # t1 = 48
srli s0, t0, 1         # logical shift: 0x7ffffffc
srai s1, t0, 1         # arithmetic shift: 0xfffffffc
andi a0, t0, 7         # a0 = 0
ori  a0, a0, 5         # a0 = 5