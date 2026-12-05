# Operating Systems Lab Programs

A collection of Linux Shell Scripting and C System Call programs completed as part of the Operating Systems (OS) Lab.

## Repository Structure

```text
os-lab-programs/
├── c-programs/
│   ├── file_operations.c
│   └── process.c
├── shell-scripts/
│   ├── calculator.sh
│   ├── case.sh
│   ├── conditions.sh
│   ├── firstprog.sh
│   ├── forloop.sh
│   ├── goat.sh
│   ├── raze.sh
│   └── whileloop.sh
├── .gitignore
└── README.md
```

## Programs Overview

### C Programs (`c-programs/`)

| File | Description | Key System Calls |
| :--- | :--- | :--- |
| `file_operations.c` | Creates `sample.txt`, writes a message, and reads it back | `open()`, `write()`, `read()`, `close()` |
| `process.c` | Creates a child process that runs `ls -l` while the parent waits | `fork()`, `getpid()`, `execlp()`, `wait()` |

### Shell Scripts (`shell-scripts/`)

| File | Description |
| :--- | :--- |
| `firstprog.sh` | Demonstrates variables and positional command-line arguments (`$0`, `$1`, `$2`, `$#`, `$@`) |
| `calculator.sh` | Reads two numbers from the user and prints their sum and difference |
| `raze.sh` | Demonstrates `if-elif-else` conditional branching (age check and grade calculator) |
| `forloop.sh` | Prints numbers 1 to 5 using a `for` loop |
| `whileloop.sh` | Prints numbers 1 to 8 using a `while` loop |
| `goat.sh` | Finds the greatest of three numbers (`a` from input, `b=54`, `c=15`) |
| `conditions.sh` | Interactive file utility checking existence, file/directory type, and read/write permissions |
| `case.sh` | Menu-driven file management utility using `case` (check, list, pwd, delete, rename, exit) |

## How to Run (Linux / WSL)

### Run Shell Scripts

```bash
cd shell-scripts
chmod +x *.sh
./firstprog.sh 43 musa
./calculator.sh
```

### Compile and Run C Programs

```bash
cd c-programs

gcc file_operations.c -o file_operations
./file_operations

gcc process.c -o process
./process
```
