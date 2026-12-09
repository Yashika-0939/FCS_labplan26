#!/bin/bash
# Program 1: Linux Installation, GCC Compiler, Time Stamping and Makefile
# Yashika Goyal 2610990939
# Part A (installing Ubuntu in VirtualBox) is done with the VirtualBox window, so it is a manual step.

lsb_release -a
free -h
df -h /

gcc --version
gcc -v 2>&1 | tail -n 2
# If GCC is missing: sudo apt update && sudo apt install build-essential

# C. Compile and run hello.c
mkdir -p ~/gcc_lab
cd ~/gcc_lab
cat > hello.c << 'EOF'
#include <stdio.h>
int main()
{
printf("Hello World\n");
return 0;
}
EOF
cat hello.c
gcc hello.c -o hello
ls
./hello

# Four stages
gcc -E hello.c -o hello.i
gcc -S hello.c
gcc -c hello.c
gcc hello.o -o hello2
ls -l
./hello2

# D. Time stamps
mkdir -p ~/time_lab
cd ~/time_lab
touch File2.txt
stat File2.txt
touch -a -t 200010192015.16 File2.txt
touch -m -t 202210181920.10 File2.txt
stat File2.txt

# E. Makefile
mkdir -p ~/makefile_lab
cd ~/makefile_lab
cat > calc.h << 'EOF'
int add(int, int);
int sub(int, int);
int mul(int, int);
EOF
cat > add.c << 'EOF'
#include "calc.h"
int add(int a, int b)
{
    return a + b;
}
EOF
cat > sub.c << 'EOF'
#include "calc.h"
int sub(int a, int b)
{
    return a - b;
}
EOF
cat > mul.c << 'EOF'
#include "calc.h"
int mul(int a, int b)
{
    return a * b;
}
EOF
cat > main.c << 'EOF'
#include <stdio.h>
#include "calc.h"
int main()
{
    printf("Welcome to main\n");
    printf("sum is %d\n", add(3, 4));
    printf("sub is %d\n", sub(3, 2));
    printf("multiply is %d\n", mul(3, 2));
    return 0;
}
EOF
printf 'test.exe: main.o add.o sub.o mul.o\n\tgcc -o test.exe main.o add.o sub.o mul.o\nmain.o: main.c calc.h\n\tgcc -c main.c\nadd.o: add.c calc.h\n\tgcc -c add.c\nsub.o: sub.c calc.h\n\tgcc -c sub.c\nmul.o: mul.c calc.h\n\tgcc -c mul.c\nclean:\n\trm -f *.o *.exe\n' > Makefile
ls
make
./test.exe
make
touch add.c
make
make clean
ls
