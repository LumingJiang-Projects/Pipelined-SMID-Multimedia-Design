# ==============================================================================
# ESE 345 SIMD Multimedia Unit - Full Instruction & Forwarding Test Program
# Covers: LI, all 8 R4 instructions, and all 16 R3 instructions (including NOP)
# Exercises EX-to-ID and WB-to-ID forwarding on consecutive instructions.
# ==============================================================================

# --- Seed base registers (including r0 as a general-purpose register) ---
LI    r0, 0, 0x0004          # r0[15:0]   = 0x0004
LI    r1, 0, 0x0003          # r1[15:0]   = 0x0003
LI    r1, 1, 0x0002          # r1[31:16]  = 0x0002 (forwards r1 from prior LI)
LI    r2, 0, 0x0005          # r2[15:0]   = 0x0005
LI    r2, 2, 0x0006          # r2[47:32]  = 0x0006 (forwards r2 from prior LI)
LI    r3, 0, 0x000A          # r3[15:0]   = 0x000A

# --- R3 Instructions with immediate/back-to-back forwarding ---
NOP                          # Does not write to RF
AU    r4, r1, r2             # r4 = r1 + r2 (unsigned word add)
AU    r5, r4, r0             # EX forward on rs1 (r4 just computed), r0 active
MAXWS r6, r5, r4             # EX forward on rs1 (r5), WB forward on rs2 (r4)
MINWS r7, r4, r6             # EX forward on rs2 (r6), WB forward on rs1 (r5/r4)
ABSDB r8, r7, r5             # EX forward on rs2 (r5), WB forward on rs1 (r7)
SFWU  r9, r8, r7             # EX forward on rs1 (r8), WB forward on rs2 (r7)
AHS   r10, r9, r8            # EX forward on rs1 (r9), WB forward on rs2 (r8)
SFHS  r11, r10, r9           # EX forward on rs1 (r10), WB forward on rs2 (r9)
AND   r12, r11, r10          # EX forward on rs1 (r11), WB forward on rs2 (r10)
OR    r13, r12, r3           # EX forward on rs1 (r12)
BCW   r14, r13               # EX forward on rs1 (r13), broadcast word
CNT1W r15, r14               # EX forward on rs1 (r14), count 1s in words
CNTLZ r16, r15               # EX forward on rs1 (r15), count leading 0s
ROTW  r17, r16, r1           # EX forward on rs1 (r16), rotate right by rs2[4:0]
MLHU  r18, r17, r2           # EX forward on rs1 (r17), unsigned low halfword mul
MLHCU r19, r18, 7            # EX forward on rs1 (r18), mul low halfword by const 7

# --- R4 Instructions (3 source operands: rs1, rs2, rs3) with forwarding ---
IMAL  r20, r19, r1, r0       # EX forward on rs1 (r19)
IMAH  r21, r20, r2, r1       # EX forward on rs1 (r20), WB forward on rs2/rs3
IMSL  r22, r21, r1, r2       # EX forward on rs1 (r21)
IMSH  r23, r22, r2, r3       # EX forward on rs1 (r22)
LMAL  r24, r23, r1, r2       # EX forward on rs1 (r23)
LMAH  r25, r24, r2, r1       # EX forward on rs1 (r24)
LMSL  r26, r25, r1, r2       # EX forward on rs1 (r25)
LMSH  r27, r26, r2, r1       # EX forward on rs1 (r26), WB forward on rs2/rs3

# --- Final forwarding check back into r0 ---
AU    r0, r27, r0            # EX forward on rs1 (r27), WB forward on rs2 (r26)
NOP
NOP
NOP