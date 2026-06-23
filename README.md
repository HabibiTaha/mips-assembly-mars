# MIPS Assembly Exercises (MARS)
Hey there!
Welcome to my collection of MIPS Assembly exercises! These programs were written for the **CPSC 3615: Computer Architecture** course. They demonstrate how high-level C programs (such as variable assignments, array sums, minimum value discovery, and array reversal) translate into hardware-level MIPS instructions.

The simulator used to test and execute these programs is the **MARS (MIPS Assembler and Runtime Simulator)**.

## Tech Stack
* MIPS Assembly
* C (used as high-level references)
* MARS Simulator (MIPS32 instruction set)

## Exercises Included

### 1. Integer Addition (`add_ints.asm` & `add_ints.c`)
Demonstrates how global variables are allocated in the `.data` segment, loaded into registers, added, and stored back to memory.
* **C Reference:** [add_ints.c](file:///C:/Users/Tahaw/SCHOOL/COMPUTER%20ARCHITECTURE/3615%20mars/add_ints.c)
* **Assembly Code:** [add_ints.asm](file:///C:/Users/Tahaw/SCHOOL/COMPUTER%20ARCHITECTURE/3615%20mars/add_ints.asm)

### 2. Array Sum and Max Element (`array_sum.asm`)
Iterates through an array to calculate its total sum and includes a modification to track and output the maximum element in the array.
* **Assembly Code:** [array_sum.asm](file:///C:/Users/Tahaw/SCHOOL/COMPUTER%20ARCHITECTURE/3615%20mars/array_sum.asm)

### 3. Array Reversal and Min Element (`ex4.asm.txt` & `ex4.c`)
Scans an array `foo` to find the minimum element, then copies elements from `bar` to `foo` in reverse order using pointer arithmetic.
* **C Reference:** [ex4.c](file:///C:/Users/Tahaw/SCHOOL/COMPUTER%20ARCHITECTURE/3615%20mars/ex4.c)
* **Assembly Code:** [ex4.asm.txt](file:///C:/Users/Tahaw/SCHOOL/COMPUTER%20ARCHITECTURE/3615%20mars/ex4.asm.txt)

## How to Run

### 1. Download MARS Simulator
To execute these assembly programs, you need the MARS simulator. It is a Java-based application:
```bash
java -jar Mars.jar
```

### 2. Assemble and Run
1. Open MARS.
2. Load any of the `.asm` files (e.g., [add_ints.asm](file:///C:/Users/Tahaw/SCHOOL/COMPUTER%20ARCHITECTURE/3615%20mars/add_ints.asm)).
3. Click **Assemble** (or press F3).
4. Click **Run** (or press F5).
5. You can inspect the register states (like `$s0`, `$s1`) and the memory segment values directly in the MARS interface.
