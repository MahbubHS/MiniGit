#include <stdio.h>
#include <string.h>

#define MINIGIT_VERSION "0.1.0"

static void print_usage(FILE *stream, const char *program)
{
    fprintf(stream, "Usage: %s [--help | --version]\n", program);
    fprintf(stream, "A lightweight, Git-inspired version control system.\n");
}

int main(int argc, char *argv[])
{
    if (argc == 1 || (argc == 2 && strcmp(argv[1], "--help") == 0)) {
        print_usage(stdout, argv[0]);
        return 0;
    }

    if (argc == 2 && strcmp(argv[1], "--version") == 0) {
        printf("MiniGit %s\n", MINIGIT_VERSION);
        return 0;
    }

    print_usage(stderr, argv[0]);
    return 2;
}
