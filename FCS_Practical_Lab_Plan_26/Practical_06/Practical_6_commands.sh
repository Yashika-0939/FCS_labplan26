#!/bin/bash
# Program 6: Linux Memory Management Commands
# Yashika Goyal 2610990939
mkdir -p ~/mem_lab
cd ~/mem_lab

free -h
vmstat 1 3

cat > sbrk_demo.c << 'EOF'
#include <stdio.h>
#include <unistd.h>
#include <stdint.h>
int main() {
    void *start = sbrk(0);
    printf("[START] Program Break: %p\n", start);
    void *prev = sbrk(131072);
    void *now = sbrk(0);
    printf("Previous Break: %p\n", prev);
    printf("New Break     : %p\n", now);
    printf("Offset        : %ld bytes\n", (char *)now - (char *)prev);
    sbrk(-131072);
    printf("[RESTORED] Program Break: %p\n", sbrk(0));
    return 0;
}
EOF
cat > malloc_demo.c << 'EOF'
#include <stdio.h>
#include <stdlib.h>
#include <unistd.h>
#include <malloc.h>
int main() {
    mallopt(M_MMAP_THRESHOLD, 128 * 1024);
    printf("PID: %d\n", getpid());
    void *small = malloc(10 * 1024);
    printf("Small (10 KB) address: %p (heap/brk)\n", small);
    void *large = malloc(500 * 1024);
    printf("Large (500 KB) address: %p (mmap)\n", large);
    free(small);
    free(large);
    return 0;
}
EOF
cat > mem_demo.c << 'EOF'
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <unistd.h>
int main() {
    printf("PID: %d\n", getpid());
    printf("Press ENTER to malloc 100MB...");
    getchar();
    size_t size = 100 * 1024 * 1024;
    char *buf = malloc(size);
    printf("Malloc done.\nPress ENTER to write to memory...");
    getchar();
    memset(buf, 'A', size);
    printf("Write done.\nPress ENTER to exit...");
    getchar();
    free(buf);
    return 0;
}
EOF

gcc -Wall sbrk_demo.c -o sbrk_demo
./sbrk_demo
gcc -Wall malloc_demo.c -o malloc_demo
./malloc_demo
gcc -Wall mem_demo.c -o mem_demo

# mem_demo normally needs a second terminal. This script feeds the ENTER key itself
# and reads /proc/PID/status at each stage (before malloc, after malloc, after memset).
rm -f /tmp/mem_fifo
mkfifo /tmp/mem_fifo
./mem_demo < /tmp/mem_fifo &
PID=$!
exec 3> /tmp/mem_fifo
sleep 1
echo; echo "Before malloc:";  grep -E "VmSize|VmRSS" /proc/$PID/status
echo >&3; sleep 1
echo; echo "After malloc:";   grep -E "VmSize|VmRSS" /proc/$PID/status
echo >&3; sleep 1
echo; echo "After memset:";   grep -E "VmSize|VmRSS" /proc/$PID/status
echo >&3
wait $PID
exec 3>&-
rm -f /tmp/mem_fifo
