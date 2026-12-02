: configures project
cmake -S . -B ./build/Release -DCMAKE_BUILD_TYPE=Release -G Ninja
if errorlevel 1 exit /b %errorlevel%

: build project
cmake --build ./build/Release
if errorlevel 1 exit /b %errorlevel%

:  run
.\build\Release\bin\ArcadeGames.exe