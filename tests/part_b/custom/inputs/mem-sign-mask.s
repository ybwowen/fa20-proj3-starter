addi t0, x0, 100       # base address = 100
addi t1, x0, -1        # 0xffffffff

sw   t1, 0(t0)         # Mem[100..103] = ff ff ff ff
lw   t2, 0(t0)         # t2 should be ffffffff

addi t1, x0, -128      # 0xffffff80
sb   t1, 1(t0)         # write byte 0x80 to address 101

lb   s0, 0(t0)         # s0 should be ffffffff
lb   s1, 1(t0)         # s1 should be ffffff80 if sign-extended
lh   a0, 0(t0)         # should be sign-extended halfword containing byte0 and byte1