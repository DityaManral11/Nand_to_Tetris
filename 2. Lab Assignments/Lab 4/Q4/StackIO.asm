
// ======================================
// LAB 4 - QUESTION 4
// STACK OPERATIONS AND MEMORY MAPPED I/O
// ======================================

// PUSH 10
@10
D=A
@SP
A=M
M=D
@SP
M=M+1

// PUSH 20
@20
D=A
@SP
A=M
M=D
@SP
M=M+1

// POP INTO R0
@SP
AM=M-1
D=M
@R0
M=D

// WRITE VALUE TO SCREEN MEMORY
@SCREEN
D=A
@R1
M=D

@R0
D=M
@SCREEN
M=D

// READ KEYBOARD MEMORY
@KBD
D=M
@R2
M=D

(END)
@END
0;JMP
