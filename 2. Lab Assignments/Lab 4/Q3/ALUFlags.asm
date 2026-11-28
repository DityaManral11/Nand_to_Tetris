
// ======================================
// LAB 4 - ALU FLAGS
// ZERO AND NEGATIVE FLAG DEMONSTRATION
// ======================================

// CASE 1: ZERO RESULT
@5
D=A
@5
D=D-A

// If result is zero, jump to ZERO
@ZERO
D;JEQ

// CASE 2: NEGATIVE RESULT
@3
D=A
@5
D=D-A

// If result is negative, jump to NEGATIVE
@NEGATIVE
D;JLT

// CASE 3: POSITIVE RESULT
@8
D=A
@3
D=D-A

// If result is positive, jump to POSITIVE
@POSITIVE
D;JGT

(END)
@END
0;JMP

(ZERO)
@100
D=A
@END
0;JMP

(NEGATIVE)
@200
D=A
@END
0;JMP

(POSITIVE)
@300
D=A
@END
0;JMP
