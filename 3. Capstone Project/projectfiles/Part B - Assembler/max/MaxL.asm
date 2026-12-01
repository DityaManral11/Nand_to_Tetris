// Computes the maximum of RAM[0] and RAM[1]
// Stores the result in RAM[2]

@0
D=M
@1
D=D-M
@10
D;JGT

@1
D=M
@2
M=D
@12
0;JMP

@0
D=M
@2
M=D

@12
0;JMP