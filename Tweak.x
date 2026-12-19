#include <unistd.h>
#include <stdint.h>
#include <stdio.h>
#include <spawn.h>

#define MEMORYSTATUS_CMD_SET_JETSAM_HIGH_WATER_MARK 5

extern char **environ;
extern int memorystatus_control(uint32_t command, int32_t pid, uint32_t flags, void *buffer, size_t buffersize);

__attribute__((constructor))
static void init_jetsam_boost(void) {
    pid_t pid = getpid();
    int ret = memorystatus_control(MEMORYSTATUS_CMD_SET_JETSAM_HIGH_WATER_MARK, pid, 850, NULL, 0);

    if (ret != 0) {
        char pid_str[16];
        snprintf(pid_str, sizeof(pid_str), "%d", pid);
        char *args[] = { "/usr/local/bin/mbjetsam", pid_str, NULL };
        pid_t child;
        posix_spawn(&child, "/usr/local/bin/mbjetsam", NULL, NULL, args, environ);
    }
}
