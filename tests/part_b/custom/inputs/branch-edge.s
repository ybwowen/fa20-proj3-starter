addi t0, x0, 0
addi t1, x0, 3

loop:
addi t0, t0, 1
blt  t0, t1, loop      # backward branch, should be taken twice

bge  t0, t1, after1    # taken
addi s0, x0, 99        # should be flushed / skipped

after1:
addi s0, t0, 10        # s0 = 13

bltu x0, t0, after2    # unsigned: 0 < 3, taken
addi s1, x0, 99        # should be skipped

after2:
addi s1, x0, -10       # s1 = fffffff6
bgeu s1, t0, done      # unsigned: large >= 3, taken
addi a0, x0, 99        # should be skipped

done:
addi a0, s0, 0         # a0 = 13