#include <unistd.h>
#include <stdlib.h>
#include <stdio.h>

int main(int argc, char *argv[]) {
    if (argc < 2) return 1;
    setuid(0);
    setgid(0);
    char cmd[128];
    snprintf(cmd, sizeof(cmd), "/usr/bin/jetsamctl -l 850 %d", atoi(argv[1]));
    return system(cmd);
}
