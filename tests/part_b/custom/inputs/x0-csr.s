addi x0, x0, 123       # should not change x0
addi t0, x0, 5         # t0 = 5

add  x0, t0, t0        # should not change x0
addi t1, x0, 0         # t1 should still be 0

addi t2, x0, 9
csrrw x0, 0x51e, t2    # tohost = t2 = 9

csrrwi x0, 0x51e, x1   # encodes uimm = 1
addi a0, x0, 7