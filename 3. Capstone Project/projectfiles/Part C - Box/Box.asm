
// Part C - Box Program
// K = 44
// Height = 20 rows
// Width = 16 pixels

(START)
    @KBD
    D=M
    @DRAW
    D;JGT

// Clear box when no key is pressed
    @17792
    D=A
    @R13
    M=D

    @20
    D=A
    @R14
    M=D

(CLEAR)
    @R13
    A=M
    M=0

    @32
    D=A
    @R13
    M=D+M

    @R14
    MD=M-1
    @CLEAR
    D;JGT

    @START
    0;JMP

// Draw black box when key is pressed
(DRAW)
    @17792
    D=A
    @R13
    M=D

    @20
    D=A
    @R14
    M=D

(FILL)
    @R13
    A=M
    M=-1

    @32
    D=A
    @R13
    M=D+M

    @R14
    MD=M-1
    @FILL
    D;JGT

    @START
    0;JMP
