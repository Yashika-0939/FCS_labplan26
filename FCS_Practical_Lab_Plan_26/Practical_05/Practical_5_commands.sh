#!/bin/bash
# Program 5: Process Creation using fork(), exec() and wait()
# Yashika Goyal 2610990939
mkdir -p ~/proc_lab
cd ~/proc_lab

cat > fork_demo.c << 'EOF'
#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <sys/types.h>
int main() {
    pid_t pid = fork();
    if (pid < 0) {
        perror("Fork failed");
        exit(EXIT_FAILURE);
    } else if (pid == 0) {
        printf("[CHILD] PID: %d | PPID: %d\n", getpid(), getppid());
    } else {
        printf("[PARENT] PID: %d | Child PID: %d\n", getpid(), pid);
    }
    return 0;
}
EOF
cat > exec_demo.c << 'EOF'
#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <sys/types.h>
int main() {
    pid_t pid = fork();
    if (pid < 0) {
        perror("Fork failed");
        exit(EXIT_FAILURE);
    } else if (pid == 0) {
        printf("[CHILD] Replacing process with ls -l\n");
        execlp("ls", "ls", "-l", NULL);
        perror("execlp failed");
        exit(EXIT_FAILURE);
    } else {
        printf("[PARENT] Child created. Parent continues.\n");
    }
    return 0;
}
EOF
cat > wait_demo.c << 'EOF'
#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <sys/types.h>
#include <sys/wait.h>
int main() {
    int status;
    pid_t pid = fork();
    if (pid < 0) {
        perror("Fork failed");
        exit(EXIT_FAILURE);
    } else if (pid == 0) {
        printf("[CHILD] Working, sleeping for 2 seconds\n");
        sleep(2);
        printf("[CHILD] Exiting with code 42\n");
        exit(42);
    } else {
        printf("[PARENT] Waiting for child %d\n", pid);
        pid_t done = wait(&status);
        if (WIFEXITED(status)) {
            printf("[PARENT] Child %d exited with code %d\n", done, WEXITSTATUS(status));
        }
    }
    return 0;
}
EOF

gcc -Wall fork_demo.c -o fork_demo
./fork_demo
./fork_demo
gcc -Wall exec_demo.c -o exec_demo
./exec_demo
gcc -Wall wait_demo.c -o wait_demo
./wait_demo
