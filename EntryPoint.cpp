
#include "raylib.h"

int screenWidth = 600;
int screenHeight = 600;


int main()
{

    InitWindow(screenWidth, screenHeight, "Arcade Games");
    SetTargetFPS(60);

    while (!WindowShouldClose())
    {

        BeginDrawing();

        EndDrawing();
    }

    CloseWindow();

    return 0;
};
