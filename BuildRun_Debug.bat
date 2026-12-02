: configures project
cmake -S . -B ./build/Debug -DCMAKE_BUILD_TYPE=Debug -G Ninja
if errorlevel 1 exit /b %errorlevel%

: build project
cmake --build ./build/Debug
if errorlevel 1 exit /b %errorlevel%

:  run
.\build\Debug\bin\ArcadeGames.exe