
# Nand2Tetris Project 6 - Assembler

# Predefined Symbol Table
symbol_table = {
    "SP": 0, "LCL": 1, "ARG": 2,
    "THIS": 3, "THAT": 4,
    "SCREEN": 16384, "KBD": 24576
}

for i in range(16):
    symbol_table["R" + str(i)] = i


# Remove comments and spaces
def clean_line(line):
    line = line.split("//")[0]
    return line.strip().replace(" ", "").replace("\t", "")


# A-Instruction
def assemble_a_instruction(instruction):
    number = int(instruction[1:])
    return "0" + format(number, "015b")


# C-Instruction
def assemble_c_instruction(instruction):

    comp_table = {
        "0": "0101010", "1": "0111111", "-1": "0111010",
        "D": "0001100", "A": "0110000",
        "!D": "0001101", "!A": "0110001",
        "-D": "0001111", "-A": "0110011",
        "D+1": "0011111", "A+1": "0110111",
        "D-1": "0001110", "A-1": "0110010",
        "D+A": "0000010", "D-A": "0010011",
        "A-D": "0000111", "D&A": "0000000",
        "D|A": "0010101",
        "M": "1110000", "!M": "1110001",
        "-M": "1110011", "M+1": "1110111",
        "M-1": "1110010", "D+M": "1000010",
        "D-M": "1010011", "M-D": "1000111",
        "D&M": "1000000", "D|M": "1010101"
    }

    dest_table = {
        "": "000", "M": "001", "D": "010",
        "MD": "011", "A": "100", "AM": "101",
        "AD": "110", "AMD": "111"
    }

    jump_table = {
        "": "000", "JGT": "001", "JEQ": "010",
        "JGE": "011", "JLT": "100", "JNE": "101",
        "JLE": "110", "JMP": "111"
    }

    dest = ""
    jump = ""

    if "=" in instruction:
        dest, instruction = instruction.split("=")

    if ";" in instruction:
        comp, jump = instruction.split(";")
    else:
        comp = instruction

    dest = ''.join(ch for ch in "AMD" if ch in dest)

    return "111" + comp_table[comp] + dest_table[dest] + jump_table[jump]


# First Pass - Label Handling
def first_pass(instructions):

    labels = symbol_table.copy()
    rom_address = 0

    for line in instructions:
        line = clean_line(line)

        if line == "":
            continue

        if line.startswith("(") and line.endswith(")"):
            label = line[1:-1]
            labels[label] = rom_address
        else:
            rom_address += 1

    return labels


# Second Pass - Variable Handling
def second_pass(instructions, labels):

    machine_codes = []
    next_variable_address = 16

    for line in instructions:
        line = clean_line(line)

        if line == "":
            continue

        if line.startswith("(") and line.endswith(")"):
            continue

        if line.startswith("@"):
            symbol = line[1:]

            if symbol.isdigit():
                address = int(symbol)
            else:
                if symbol not in labels:
                    labels[symbol] = next_variable_address
                    next_variable_address += 1

                address = labels[symbol]

            machine_codes.append("0" + format(address, "015b"))

        else:
            machine_codes.append(assemble_c_instruction(line))

    return machine_codes


# Complete Assembler
def assemble_file(input_file):

    with open(input_file, "r") as file:
        instructions = file.readlines()

    labels = first_pass(instructions)
    machine_codes = second_pass(instructions, labels)

    output_file = input_file.rsplit(".", 1)[0] + ".hack"

    with open(output_file, "w") as file:
        for code in machine_codes:
            file.write(code + "\n")

    print("Assembler Completed!")
    print("Output File:", output_file)


# Main Program - Test All Official Files

# if __name__ == "__main__":

#     test_files = [
#         "add/Add.asm",
#         "max/Max.asm",
#         "max/MaxL.asm",
#         "rect/Rect.asm",
#         "rect/RectL.asm",
#         "pong/Pong.asm",
#         "pong/PongL.asm"
#     ]

#     for file_name in test_files:
#         print("\nTesting:", file_name)
#         assemble_file(file_name)


if __name__ == "__main__":
    assemble_file("../Part C - Box/Box.asm")