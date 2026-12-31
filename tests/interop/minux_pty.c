/* Copyright 2026 Nils Kopal. SPDX-License-Identifier: Apache-2.0
 * Exercise the shipped application on a real MinUX pseudoterminal. */
#include <fcntl.h>
#include <poll.h>
#include <signal.h>
#include <stdint.h>
#include <stdio.h>
#include <string.h>
#include <sys/ioctl.h>
#include <sys/wait.h>
#include <unistd.h>

#define FIX "/home/user/fixtures/"
#define FILE_PATH "/home/user/sample.bin"
#define DUMMY "minux-test-only"

static int load(const char *path, char *out, size_t cap) {
    int fd = open(path, O_RDONLY);
    if (fd < 0) return 0;
    int n = read(fd, out, cap - 1);
    close(fd);
    if (n <= 0) return 0;
    out[n] = 0;
    return 1;
}

static int expect(int fd, const char *marker) {
    char output[512] = {0};
    for (size_t i = 0; i + 1 < sizeof(output); i++) {
        struct pollfd p = {fd, POLLIN, 0};
        if (poll(&p, 1, 30000) <= 0 || read(fd, output + i, 1) != 1) break;
        if (strstr(output, DUMMY)) return 0;
        if (strstr(output, marker)) return 1;
        if (strstr(output, "SSH operation failed (") && output[i] == ')') break;
        if (strstr(output, "Password: ")) return 0;
    }
    printf("Missing %s, received %s\n", marker, output);
    return 0;
}

static int probe(char *argv[], const char *marker, int expected, int login, int shell) {
    struct { int master, slave, index; unsigned reserved; } pty = {0};
    register int64_t result __asm__("rax") = 444; /* MinUX openpty */
    __asm__ volatile("int $0x80" : "+a"(result) : "D"(&pty) : "rcx", "r11", "memory", "cc");
    if (result) return 0;
    unsigned char before[8], after[8];
    if (ioctl(pty.slave, 0x5401, before)) return 0;
    pid_t pid = fork();
    if (pid == 0) {
        close(pty.master);
        dup2(pty.slave, 0);
        dup2(pty.slave, 1);
        close(pty.slave);
        execv(argv[0], argv);
        _exit(127);
    }
    int ok = 0, status = 0, fd = pty.master;
    if (pid < 0) goto done;
    if (login) {
        if (!expect(fd, "Password: ")) goto done;
        if (write(fd, DUMMY "\n", sizeof(DUMMY)) != sizeof(DUMMY)) goto done;
    }
    if (!expect(fd, marker)) goto done;
    if (shell == 2) {
        if (write(fd, "\035", 1) != 1) goto done;
    } else if (shell) {
        if (write(fd, "minux-ok\r", 9) != 9 || !expect(fd, "echo:minux-ok")) goto done;
        if (write(fd, "exit\r", 5) != 5 || !expect(fd, "bye")) goto done;
    }
    if (waitpid(pid, &status, 0) != pid) goto done;
    pid = -1;
    if (!WIFEXITED(status) || WEXITSTATUS(status) != expected) {
        printf("Unexpected status %d\n", status);
        goto done;
    }
    if (ioctl(pty.slave, 0x5401, after) || memcmp(before, after, sizeof(before))) {
        puts("Terminal attributes changed");
        goto done;
    }
    ok = 1;
done:
    if (pid > 0) {
        kill(pid, SIGKILL);
        waitpid(pid, &status, 0);
    }
    close(pty.slave);
    close(fd);
    return ok;
}

int main(void) {
    char port[8], pin[60];
    if (!load(FIX "port", port, sizeof(port)) || !load(FIX "pin", pin, sizeof(pin))) return 1;
    char *args[] = {FIX "msssh", "10.0.2.2", port, "tester", pin, NULL, NULL, NULL, NULL};
    char *help[] = {FIX "msssh", "--help", NULL};
    if (!probe(help, "Transfers refuse", 0, 0, 0)) return 7;
    char save = pin[7];
    pin[7] = save == 'A' ? 'B' : 'A';
    if (!probe(args, "Host key mismatch", 1, 0, 0)) return 2;
    puts("MINUX_PIN_REJECTED");
    pin[7] = save;
    if (!probe(args, "welcome", 0, 1, 1)) return 3;
    puts("MINUX_SHELL_OK");
    args[5] = "get"; args[6] = "/sample.bin"; args[7] = FILE_PATH;
    if (!probe(args, "Transfer complete", 0, 1, 0)) return 4;
    puts("MINUX_GET_OK");
    args[6] = "/different.bin";
    if (!probe(args, "SSH operation failed", 1, 1, 0)) return 5;
    puts("MINUX_NO_REPLACE_OK");
    args[5] = "put"; args[6] = FILE_PATH; args[7] = "/returned.bin";
    if (!probe(args, "Transfer complete", 0, 1, 0)) return 6;
    puts("MINUX_PUT_OK");
    args[5] = NULL;
    if (!probe(args, "Authentication failed", 1, 1, 0)) return 8;
    puts("MINUX_AUTH_REFUSED");
    if (!probe(args, "welcome", 0, 1, 2)) return 9;
    puts("MINUX_DISCONNECT_OK");
    return 37;
}
