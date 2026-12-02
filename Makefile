# Compilers and compilation flags
NASM = nasm
CC = gcc

NASMFLAGS = -f elf
CFLAGS = -m32
LDFLAGS = -m32 -no-pie

# Location of the source files
SRC = Worksheet1/src

# All programs that need to be built
TARGETS = task1 task1_2 task2_1 task2_2 task2_3

# Default rule - builds all five programs
all: $(TARGETS)

# Compile the C driver
$(SRC)/driver.o: $(SRC)/driver.c
	$(CC) $(CFLAGS) -c $< -o $@

# Assemble the provided I/O library
$(SRC)/asm_io.o: $(SRC)/asm_io.asm
	$(NASM) $(NASMFLAGS) $< -o $@

# Assemble each task into an object file
$(SRC)/%.o: $(SRC)/%.asm $(SRC)/asm_io.inc
	$(NASM) $(NASMFLAGS) -I$(SRC)/ $< -o $@

# Link each program with the driver and I/O library
$(TARGETS): %: $(SRC)/%.o $(SRC)/driver.o $(SRC)/asm_io.o
	$(CC) $(LDFLAGS) $^ -o $(SRC)/$@

# Remove compiled files
clean:
	rm -f $(SRC)/*.o $(addprefix $(SRC)/,$(TARGETS))

.PHONY: all clean $(TARGETS)