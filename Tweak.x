#include <unistd.h>
#include <stdint.h>
#include <stdio.h>
#include <stdlib.h>

#define MEMORYSTATUS_CMD_SET_JETSAM_HIGH_WATER_MARK 5

extern int memorystatus_control(uint32_t command, int32_t pid, uint32_t flags, void *buffer, size_t buffersize);

__attribute__((constructor))
static void init_jetsam_boost(void) {
    pid_t pid = getpid();
    int ret = memorystatus_control(MEMORYSTATUS_CMD_SET_JETSAM_HIGH_WATER_MARK, pid, 850, NULL, 0);
    
    if (ret != 0) {
        char cmd[128];
        snprintf(cmd, sizeof(cmd), "/usr/local/bin/mbjetsam %d &", pid);
        system(cmd);
    }
}
