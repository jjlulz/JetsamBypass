#include <unistd.h>
#include <stdlib.h>
#include <stdio.h>
#include <spawn.h>
#include <sys/wait.h>

extern char **environ;

int main(int argc, char *argv[]) {
    if (argc < 2) return 1;
    setuid(0);
    setgid(0);

    char *args[] = { "/usr/bin/jetsamctl", "-l", "850", argv[1], NULL };
    pid_t pid;
    int status = posix_spawn(&pid, "/usr/bin/jetsamctl", NULL, NULL, args, environ);
    if (status == 0) {
        waitpid(pid, &status, 0);
    }
    return status;
}
