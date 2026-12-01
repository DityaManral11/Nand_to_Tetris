// Draws a rectangle at the top left of the screen.
// The rectangle is 16 pixels wide and R0 pixels tall.

@0
D=M
@END
D;JLE

@SCREEN
D=A
@address
M=D

(LOOP)
@address
A=M
M=-1

@32
D=A
@address
M=D+M

@R0
MD=M-1

@LOOP
D;JGT

(END)
@END
0;JMP