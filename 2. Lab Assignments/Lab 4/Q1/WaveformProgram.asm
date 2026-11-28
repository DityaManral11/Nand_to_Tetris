
// Task 1: ALU and Control Signal Tracing

// Instruction 1: Load value 10 into A
@10

// Instruction 2: Copy A into D
D=A

// Instruction 3: Load value 5 into A
@5

// Instruction 4: Add A and D
D=D+A

// Instruction 5: Select RAM address 0
@R0

// Instruction 6: Store result in RAM[0]
M=D

// Instruction 7: Subtract 3 from D
@3
D=D-A

// Instruction 8: Store updated result in RAM[1]
@R1
M=D

(END)
@END
0;JMP
