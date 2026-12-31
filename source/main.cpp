#include <switch.h>

#include <cstdio>

int main(int argc, char* argv[]) {
    (void)argc;
    (void)argv;

    consoleInit(nullptr);

    consoleClear();
    std::printf("\x1b[1;34mgdriveDOC\x1b[0m\n");
    std::printf("Google Drive for Nintendo Switch\n");
    std::printf("----------------------------------------\n\n");
    std::printf("Initial application build\n\n");
    std::printf("The Google Drive connection is not enabled yet.\n");
    std::printf("This first milestone verifies the app launches\n");
    std::printf("and renders correctly on your Switch.\n\n");
    std::printf("Press + to exit.\n");

    consoleUpdate(nullptr);

    while (appletMainLoop()) {
        hidScanInput();
        const u64 kDown = hidKeysDown(CONTROLLER_P1_AUTO);

        if (kDown & KEY_PLUS) {
            break;
        }

        consoleUpdate(nullptr);
    }

    consoleExit();
    return 0;
}
