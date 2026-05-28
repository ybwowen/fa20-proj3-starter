addi t0, x0, 1

jal  ra, func          # ra should get PC + 4
addi t0, t0, 100       # should be flushed after jal

return_here:
addi t0, t0, 10        # t0 = 11
beq  x0, x0, done
addi t0, t0, 100       # should be flushed

func:
addi t1, x0, 7
jalr t2, ra, 0         # jump back to return_here, t2 should get PC + 4
addi t1, t1, 100       # should be flushed after jalr

done:
addi a0, t0, 0         # a0 = 11